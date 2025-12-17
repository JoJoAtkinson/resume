#import "lib/ui.typ": apply_theme
#import "lib/ui.typ": section_heading
#import "sections/header.typ": header
#import "sections/summary.typ": summary_section
#import "sections/skills.typ": skills_section
#import "sections/experience.typ": experience_section
#import "sections/projects.typ": projects_section
#import "sections/education.typ": education_section

#let render(base, profile) = {
  apply_theme({
    header(base.person, profile)
    summary_section(profile)
    section_heading("Skills")
    skills_section(profile)
    experience_section(base.experience, profile)
    projects_section(base.projects, profile)
    education_section(base.education)
  })
}
