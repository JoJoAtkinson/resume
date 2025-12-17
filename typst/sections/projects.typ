#import "../lib/ui.typ": section_heading, theme, two_col

#let project_entry(project) = {
  two_col(
    text(weight: theme.header_weight)[#project.name],
    text(size: theme.small_size, fill: theme.muted)[#project.link],
  )

  if project.description != none and project.description != "" {
    text(fill: theme.muted)[#project.description]
  }

  if project.bullets != none and project.bullets.len() > 0 {
    list(..project.bullets.map(b => [#b]))
  }

  v(6pt)
}

#let projects_section(projects, profile) = if projects == none or projects.len() == 0 {
  none
} else {
  section_heading("Projects")
  for project in projects {
    project_entry(project)
  }
  v(2pt)
}
