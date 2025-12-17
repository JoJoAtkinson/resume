#import "../lib/ui.typ": last_paren_pos, section_heading, theme

#let skills_section(profile) = if profile.highlight_skills == none or profile.highlight_skills.len() == 0 {
  none
} else {
  let items = profile.highlight_skills

  let left_len = calc.ceil(items.len() / 2.0)
  let left_items = items.slice(0, left_len)
  let right_items = items.slice(left_len)

  let line_for = skill => {
    let pos = last_paren_pos(skill)
    if pos == none {
      [#skill]
    } else {
      [
        #skill.slice(0, pos)
        #text(fill: theme.muted)[#skill.slice(pos)]
      ]
    }
  }

  grid(
    columns: (1fr, 1fr),
    gutter: 24pt,
    [
      #list(
        tight: true,
        indent: 1.1em,
        body-indent: 0.25em,
        ..left_items.map(s => line_for(s)),
      )
    ],
    [
      #list(
        tight: true,
        indent: 1.1em,
        body-indent: 0.25em,
        ..right_items.map(s => line_for(s)),
      )
    ],
  )

  v(12pt)
}
