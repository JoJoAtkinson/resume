from __future__ import annotations

import argparse
import datetime as _dt
import pathlib
import re
import shutil
import subprocess
import sys
import textwrap


def _find_repo_root(start: pathlib.Path) -> pathlib.Path:
    start = start.resolve()
    for candidate in (start, *start.parents):
        if (candidate / "pyproject.toml").is_file() and (candidate / "typst" / "resume.typ").is_file():
            return candidate
        if (candidate / ".git").exists() and (candidate / "typst").is_dir():
            return candidate
    raise RuntimeError("Could not locate repo root. Run from inside the repo.")


def _require_typst() -> str:
    typst = shutil.which("typst")
    if typst:
        return typst
    raise RuntimeError(
        "Typst is not installed or not on PATH.\n\n"
        "macOS (Homebrew): brew install typst\n"
        "Other: https://github.com/typst/typst"
    )


def _typst_project_args(root: pathlib.Path) -> list[str]:
    args = ["--root", str(root)]
    fonts_dir = root / "typst" / "fonts"
    if fonts_dir.is_dir():
        args.extend(["--font-path", str(fonts_dir)])
    return args


def _slugify_profile(name: str) -> str:
    name = name.strip().lower()
    name = re.sub(r"[^a-z0-9_-]+", "-", name)
    name = re.sub(r"-{2,}", "-", name).strip("-")
    if not name:
        raise ValueError("Profile name must contain at least one letter/number.")
    return name


def _profile_dir(root: pathlib.Path) -> pathlib.Path:
    return root / "typst" / "profiles"


def _profile_path(root: pathlib.Path, profile: str) -> pathlib.Path:
    return _profile_dir(root) / f"{profile}.typ"


def _list_profiles(root: pathlib.Path) -> list[str]:
    profiles_dir = _profile_dir(root)
    if not profiles_dir.is_dir():
        return []
    profiles: list[str] = []
    for path in sorted(profiles_dir.glob("*.typ")):
        if path.name.startswith("_"):
            continue
        profiles.append(path.stem)
    return profiles


def _write_wrapper(root: pathlib.Path, profile: str) -> pathlib.Path:
    build_dir = root / ".build"
    build_dir.mkdir(parents=True, exist_ok=True)
    wrapper_path = build_dir / f"{profile}.typ"
    wrapper_path.write_text(
        "\n".join(
            [
                '#import "../typst/resume.typ": render',
                '#import "../typst/data/base.typ": base',
                f'#import "../typst/profiles/{profile}.typ": profile',
                "",
                "#render(base, profile)",
                "",
            ]
        ),
        encoding="utf-8",
    )
    return wrapper_path


def _run(cmd: list[str], *, cwd: pathlib.Path) -> None:
    subprocess.run(cmd, cwd=str(cwd), check=True)


def _cmd_build(args: argparse.Namespace) -> int:
    root = _find_repo_root(pathlib.Path.cwd())
    profile = args.profile
    path = _profile_path(root, profile)
    if not path.is_file():
        available = _list_profiles(root)
        hint = f"Available profiles: {', '.join(available)}" if available else "No profiles found."
        raise RuntimeError(f"Unknown profile: {profile}\n{hint}")

    out_path = pathlib.Path(args.out) if args.out else (root / "dist" / f"{profile}.pdf")
    out_path.parent.mkdir(parents=True, exist_ok=True)

    wrapper = _write_wrapper(root, profile)
    typst = _require_typst()
    mode = "watch" if args.watch else "compile"

    _run([typst, mode, *_typst_project_args(root), str(wrapper), str(out_path)], cwd=root)

    if args.open:
        if sys.platform == "darwin":
            _run(["open", str(out_path)], cwd=root)
        elif sys.platform.startswith("linux"):
            _run(["xdg-open", str(out_path)], cwd=root)
        else:
            raise RuntimeError(f"--open is not supported on platform: {sys.platform}")

    return 0


def _cmd_build_all(args: argparse.Namespace) -> int:
    root = _find_repo_root(pathlib.Path.cwd())
    profiles = _list_profiles(root)
    if not profiles:
        raise RuntimeError("No profiles found in typst/profiles.")

    typst = _require_typst()
    out_dir = pathlib.Path(args.out_dir) if args.out_dir else (root / "dist")
    if not out_dir.is_absolute():
        out_dir = root / out_dir
    out_dir.mkdir(parents=True, exist_ok=True)

    for profile in profiles:
        wrapper = _write_wrapper(root, profile)
        out_path = out_dir / f"{profile}.pdf"
        _run([typst, "compile", *_typst_project_args(root), str(wrapper), str(out_path)], cwd=root)
        print(f"Built {out_path.relative_to(root)}")
    return 0


def _cmd_new_profile(args: argparse.Namespace) -> int:
    root = _find_repo_root(pathlib.Path.cwd())
    profile = _slugify_profile(args.name)
    dest = _profile_path(root, profile)
    if dest.exists():
        raise RuntimeError(f"Profile already exists: {dest.relative_to(root)}")

    template = _profile_dir(root) / "_template.typ"
    if not template.is_file():
        raise RuntimeError(f"Missing template: {template.relative_to(root)}")

    content = template.read_text(encoding="utf-8")
    content = content.replace('label: "CHANGEME"', f'label: "{profile}"', 1)

    dest.write_text(content, encoding="utf-8")
    print(f"Created {dest.relative_to(root)}")
    return 0


def _cmd_import_docx(_: argparse.Namespace) -> int:
    from resume_tools.docx import extract_docx_text

    root = _find_repo_root(pathlib.Path.cwd())
    docx_path = _resolve_docx_path(_.path)

    extracted = extract_docx_text(docx_path)
    if not extracted.paragraphs:
        raise RuntimeError(f"No text found in: {docx_path}")

    timestamp = _dt.datetime.now().strftime("%Y%m%d-%H%M%S")
    out_dir = root / "imports" / f"{docx_path.stem}-{timestamp}"
    out_dir.mkdir(parents=True, exist_ok=False)

    raw_path = out_dir / "raw.txt"
    raw_path.write_text("\n".join(extracted.paragraphs) + "\n", encoding="utf-8")

    prompt_path = out_dir / "prompt.md"
    prompt_path.write_text(_build_conversion_prompt(extracted.paragraphs), encoding="utf-8")

    print(f"Wrote {raw_path.relative_to(root)}")
    print(f"Wrote {prompt_path.relative_to(root)}")
    return 0


def _resolve_docx_path(value: str | None) -> pathlib.Path:
    if value:
        return pathlib.Path(value).expanduser().resolve()

    downloads = pathlib.Path.home() / "Downloads"
    if not downloads.is_dir():
        raise RuntimeError(f"Downloads folder not found: {downloads}")

    candidates = sorted(downloads.glob("*.docx"), key=lambda p: p.stat().st_mtime, reverse=True)
    if not candidates:
        raise RuntimeError(f"No .docx files found in: {downloads}")
    return candidates[0]


def _build_conversion_prompt(paragraphs: list[str]) -> str:
    raw_text = "\n".join(paragraphs).strip()
    return textwrap.dedent(
        f"""\
        # Typst resume import prompt

        You are helping me convert my existing resume (raw text below) into this repo's Typst data format.

        **Repo goal:** Stable history lives in `typst/data/base.typ`. Job-specific content lives in `typst/profiles/*.typ`.

        ## Output required

        Produce exactly **two files** (as code blocks):

        1) `typst/data/base.typ`
        - Define `#let base = (...)`
        - Put my stable history here: contact info, experience history, projects, education.
        - For experience bullets, use the repo's tagged bullet format:
          - `(text: "...", tags: ("core", "backend"))`

        2) `typst/profiles/default.typ`
        - Define `#let profile = (...)`
        - Put the adjustable content here: `target_title`, `summary`, `highlight_skills`, `focus_tags`.

        ## Rules

        - Do **not** invent facts. If something is missing/unclear, use `CHANGEME` or omit it and list questions at the end.
        - Keep bullets concise, action-oriented, and specific (numbers if present in the source).
        - Tag every experience bullet with `"core"` plus 1–2 of these tags when relevant:
          - `backend`, `frontend`, `infra`, `data`, `ml`, `security`, `performance`, `architecture`, `product`, `leadership`, `testing`, `mobile`

        ## File schemas (examples)

        `typst/data/base.typ` should look like:

        ```typst
        #let base = (
          person: (
            name: "YOUR NAME",
            location: "City, ST",
            email: "you@example.com",
            phone: "+1 (555) 555-5555",
            linkedin: "linkedin.com/in/you",
            github: "github.com/you",
            website: "you.com",
          ),
          experience: (
            (
              company: "Company",
              title: "Title",
              location: "City, ST",
              dates: "YYYY — YYYY",
              bullets: (
                (text: "Did X, resulting in Y.", tags: ("core", "backend")),
              ),
            ),
          ),
          projects: (...),
          education: (...),
        )
        ```

        `typst/profiles/default.typ` should look like:

        ```typst
        #let profile = (
          label: "default",
          target_title: "CHANGEME",
          summary: (
            "Sentence 1.",
            "Sentence 2.",
          ),
          highlight_skills: (
            "Skill A",
            "Skill B",
          ),
          focus_tags: ("backend", "infra"),
          max_bullets_per_role: 4,
        )
        ```

        ## Raw resume text

        ```text
        {raw_text}
        ```
        """
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="resume")
    sub = parser.add_subparsers(dest="command", required=True)

    build = sub.add_parser("build", help="Build a resume PDF for a profile.")
    build.add_argument("--profile", "-p", default="default")
    build.add_argument("--out", "-o", default=None, help="Output PDF path (default: dist/<profile>.pdf).")
    build.add_argument("--watch", action="store_true", help="Rebuild on changes.")
    build.add_argument("--open", action="store_true", help="Open the PDF after building.")
    build.set_defaults(func=_cmd_build)

    build_all = sub.add_parser("build-all", help="Build PDFs for all profiles.")
    build_all.add_argument("--out-dir", default="dist", help="Directory to write PDFs into.")
    build_all.set_defaults(func=_cmd_build_all)

    new_profile = sub.add_parser("new-profile", help="Create a new profile file.")
    new_profile.add_argument("name", help="Profile name (e.g. acme, data-eng, ml).")
    new_profile.set_defaults(func=_cmd_new_profile)

    import_docx = sub.add_parser("import-docx", help="Extract text from a DOCX and create a prompt.")
    import_docx.add_argument("path", nargs="?", default=None, help="Path to the exported DOCX.")
    import_docx.set_defaults(func=_cmd_import_docx)

    args = parser.parse_args(argv)
    try:
        return int(args.func(args))
    except BrokenPipeError:
        return 0
    except Exception as exc:  # noqa: BLE001 - CLI boundary
        message = str(exc).strip() or exc.__class__.__name__
        sys.stderr.write(textwrap.dedent(message).rstrip() + "\n")
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
