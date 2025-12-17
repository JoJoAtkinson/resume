#import "../lib/ui.typ": present, theme, three_col

#let header(person, profile) = {
  align(center, text(size: theme.name_size, weight: theme.header_weight)[#person.name])
  v(4pt)

  let linkedin = if present(person.linkedin) {
    link(person.linkedin)[#text(fill: theme.link)[#underline[LinkedIn Profile]]]
  } else {
    []
  }

  three_col(
    text(size: theme.small_size)[#person.phone],
    text(size: theme.small_size)[#person.email],
    text(size: theme.small_size)[#linkedin],
  )
  v(2pt)
  line(length: 100%, stroke: (paint: theme.rule, thickness: 1pt))
  v(10pt)

  if profile.target_title != none and profile.target_title != "" {
    let title = profile.target_title.replace(" / ", " | ")
    align(center, text(size: theme.title_size, weight: theme.header_weight)[#title])
    v(10pt)
  }
}
