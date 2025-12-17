#let summary_section(profile) = if profile.summary == none or profile.summary.len() == 0 {
  none
} else {
  set par(justify: true)
  profile.summary.join(" ")
  v(10pt)
}
