from __future__ import annotations

from dataclasses import dataclass
import pathlib
import re
import zipfile
import xml.etree.ElementTree as ET


@dataclass(frozen=True)
class DocxText:
    paragraphs: list[str]


_W_NS = {"w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main"}


def extract_docx_text(path: pathlib.Path) -> DocxText:
    path = path.expanduser().resolve()
    if not path.is_file():
        raise FileNotFoundError(path)
    if path.suffix.lower() != ".docx":
        raise ValueError(f"Expected a .docx file, got: {path.name}")

    with zipfile.ZipFile(path) as zf:
        xml_bytes = zf.read("word/document.xml")

    doc = ET.fromstring(xml_bytes)
    paragraphs: list[str] = []

    for paragraph in doc.findall(".//w:p", _W_NS):
        runs: list[str] = []
        for text_node in paragraph.findall(".//w:t", _W_NS):
            if text_node.text:
                runs.append(text_node.text)
        if not runs:
            continue

        text = "".join(runs)
        text = re.sub(r"\s+", " ", text).strip()
        if text:
            paragraphs.append(text)

    return DocxText(paragraphs=paragraphs)

