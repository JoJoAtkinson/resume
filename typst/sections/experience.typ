#import "../lib/ui.typ": format_dates, section_heading, theme, two_col

#let _matches_focus(tags, focus) = tags.any(tag => focus.contains(tag))

#let _company_intro(company) = if company == "CarMax" {
  "Leading U.S. retailer of used cars, delivering seamless buying experiences through innovative technology."
} else if company == "Capital One" {
  "Financial holding company that engages in the provision of financial products and services."
} else {
  none
}

#let _select_bullets(bullets, focus_tags, max) = {
  let focus = if focus_tags == none { () } else { focus_tags }

  let selected = if focus.len() == 0 {
    bullets
  } else {
    let filtered = bullets.filter(b => b.tags.contains("core") or _matches_focus(b.tags, focus))
    if filtered.len() > 0 { filtered } else { bullets }
  }

  if max == none or max <= 0 or selected.len() <= max { selected } else { selected.slice(0, max) }
}

#let experience_entry(role, profile) = {
  let left = [
    #text(size: 11pt, weight: theme.header_weight)[#role.title]
    #text(fill: theme.muted)[#(" — " + role.company)]
    #if role.location != none and role.location != "" { text(fill: theme.muted)[#(" · " + role.location)] }
  ]

  two_col(left, text(fill: theme.muted)[#format_dates(role.dates)])

  let bullets = _select_bullets(role.bullets, profile.focus_tags, profile.max_bullets_per_role)
  list(..bullets.map(b => [#b.text]))
  v(4pt)
}

#let experience_section(experience, profile) = if experience == none or experience.len() == 0 {
  none
} else {
  section_heading("Experience")
  let grouped = experience.fold((), (groups, role) => {
    let idx = groups.position(g => g.company == role.company)
    if idx == none {
      groups + ((company: role.company, location: role.location, roles: (role,)),)
    } else {
      let g = groups.at(idx)
      groups.slice(0, idx) + ((..g, roles: g.roles + (role,)),) + groups.slice(idx + 1)
    }
  })

  for group in grouped {
    let intro = _company_intro(group.company)
    
    if intro != none {
      let first_dates = group.roles.at(0).dates
      let last_dates = group.roles.last().dates
      let span = if first_dates == last_dates {
        first_dates
      } else {
        let end_part = first_dates.split("–").last().trim()
        let start_part = last_dates.split("–").first().trim()
        start_part + " – " + end_part
      }
      two_col(
        text(size: 14pt, weight: theme.header_weight)[#(group.company + (if group.location != none and group.location != "" { ", " + group.location } else { "" }))],
        text(size: 14pt, weight: theme.header_weight)[#format_dates(span)],
      )
      text(fill: theme.muted)[#intro]
      v(4pt)
    }

    for (idx, role) in group.roles.enumerate() {
      if idx != 0 and intro != none {
        v(2pt)
      }
      experience_entry(role, profile)
      
      // Page break after first Capital One position (Principal Software Engineer)
      if group.company == "Capital One" and idx == 0 {
        pagebreak()
      }
    }
  }
  v(2pt)
}
