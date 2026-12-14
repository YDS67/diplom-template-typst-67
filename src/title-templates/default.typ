#import "../component/title.typ": (
  approved-and-agreed-fields,
  detailed-sign-field,
  per-line,
)
#import "../utils.typ": fetch-field, sign-field

#let arguments(..args, year: auto) = {
  let args = args.named()
  args.organization = fetch-field(
    args.at("organization", default: none),
    ("*full", "short"),
    hint: "организация",
  )
  args.department = fetch-field(
    args.at("department", default: none),
    ("*full", "short"),
    hint: "кафедра",
  )
  args.supervisor = fetch-field(
    args.at("supervisor", default: none),
    ("name*", "position*", "year"),
    default: (year: auto),
    hint: "согласования",
  )
  args.agreed-by = fetch-field(
    args.at("agreed-by", default: none),
    ("name*", "position*", "year"),
    default: (year: auto),
    hint: "утверждения",
  )
  args.student = fetch-field(
    args.at("student", default: none),
    ("position*", "name*", "title"),
    default: (title: "Руководитель НИР,"),
    hint: "руководителя",
  )
  args.consultant = fetch-field(
    args.at("consultant", default: none),
    ("position*", "name*", "title"),
    default: (title: "Руководитель НИР,"),
    hint: "руководителя",
  )

  return args
}

#let template(
  ministry: none,
  organization: (full: none, short: none),
  department: (full: none, short: none),
  udk: none,
  research-number: none,
  report-number: none,
  supervisor: (name: none, position: none, year: auto),
  agreed-by: (name: none, position: none, year: none),
  report-type: "Отчёт",
  about: none,
  bare-subject: false,
  research: none,
  subject: none,
  part: none,
  stage: none,
  federal: none,
  student: (position: none, name: none, title: none),
  consultant: (position: none, name: none, title: none),
  performer: none,
) = {
  per-line(
    force-indent: true,
    ministry,
    (value: organization.full, when-present: organization.full),
    (value: department.full, when-present: department.full),
  )

  approved-and-agreed-fields(supervisor, agreed-by)

  per-line(
    align: center,
    indent: 2fr,
    (value: text(size: 1.2em)[#report-type], when-present: report-type),
    (value: text(size: 1.2em)[по теме:], when-rule: not bare-subject),
    (value: text(size: 1.2em, weight: "bold")[#subject], when-present: subject),
  )

  if student.name != none {
    let title = if type(student.title) == str and student.title != "" {
      student.title + linebreak()
    } else {
      none
    }
    sign-field(student.at("name"), [#title #student.at("position")])
  }

  if consultant.name != none {
    let title = if type(consultant.title) == str and consultant.title != "" {
      consultant.title + linebreak()
    } else {
      none
    }
    sign-field(consultant.at("name"), [#title #consultant.at("position")])
  }

  v(0.5fr)
}
