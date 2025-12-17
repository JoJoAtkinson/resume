#import "../lib/ui.typ": format_dates, section_heading, theme, two_col

#let education_entry(edu) = {
  let left = [
    #text(weight: theme.header_weight)[#edu.degree]
    #text(fill: theme.muted)[#(" — " + edu.school)]
    #if edu.location != none and edu.location != "" { text(fill: theme.muted)[#(" · " + edu.location)] }
  ]

  two_col(left, text(fill: theme.muted)[#format_dates(edu.dates)])
  v(4pt)
}

#let education_section(education) = if education == none or education.len() == 0 {
  none
} else {
  section_heading("Education")
  for edu in education {
    education_entry(edu)
  }
}
