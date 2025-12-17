#let theme = (
  font: "Source Sans 3",
  body_size: 10.5pt,
  small_size: 9.5pt,
  section_size: 10.5pt,
  name_size: 20pt,
  title_size: 12pt,
  header_weight: 600,
  leading: 0.7em,

  text: rgb("#111111"),
  muted: rgb("#777777"),
  link: rgb("1155cc"),
  rule: rgb("#111111"),
  bullet: "•",
)

#let apply_theme(body) = {
  set page(
    paper: "us-letter",
    margin: (top: 0.55in, bottom: 0.55in, left: 0.75in, right: 0.75in),
  )
  set text(font: theme.font, size: theme.body_size, fill: theme.text)
  set par(leading: theme.leading)
  set list(tight: true, marker: theme.bullet, indent: 1.25em, body-indent: 0.25em)
  body
}

#let present(value) = value != none and value != ""

#let join_present(values, sep: " • ") = values.filter(present).join(sep)

#let last_paren_pos(s) = range(0, s.len()).fold(none, (acc, i) => if s.slice(i).starts-with(" (") { i } else { acc })

#let two_col(left, right_col) = grid(
  columns: (1fr, auto),
  gutter: 6pt,
  left,
  align(right, right_col),
)

#let three_col(left_col, middle_col, right_col) = grid(
  columns: (auto, 1fr, auto),
  gutter: 12pt,
  align(left, left_col),
  align(center, middle_col),
  align(right, right_col),
)

#let section_heading(title) = {
  align(center, text(size: theme.section_size, weight: theme.header_weight)[#upper(title)])
  v(6pt)
}

#let format_dates(dates) = {
  let months = (
    "january": "Jan",
    "february": "Feb",
    "march": "Mar",
    "april": "Apr",
    "may": "May",
    "june": "Jun",
    "july": "Jul",
    "august": "Aug",
    "september": "Sep",
    "october": "Oct",
    "november": "Nov",
    "december": "Dec",
  )

  let out = dates
  for (k, v) in months.pairs() {
    out = out.replace(upper(k.slice(0, 1)) + k.slice(1), v)
    out = out.replace(k, v)
  }

  out.replace("—", "–")
}
