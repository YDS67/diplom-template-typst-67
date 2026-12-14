#import "../utils.typ": fetch-field, unbreak-name

#let detailed-sign-field(title, name, position, year) = {
  assert(
    type(name) == str,
    message: "Некорректный тип поля name в detailed-sign-field, должен быть строкой",
  )
  assert(
    type(position) == str,
    message: "Некорректный тип поля position в detailed-sign-field, должен быть строкой",
  )
  table(
    stroke: none,
    align: left,
    inset: (x: 0%),
    columns: (8pt, 2fr, 2pt, 10pt, 2fr, auto, 45pt),
    table.cell(colspan: 7)[#text(weight: "bold")[#title]],
    table.cell(colspan: 7)[#position],
    table.cell(colspan: 7)[],
    table.cell(colspan: 7)[],
    table.cell(colspan: 5)[], table.cell(
      colspan: 2,
      align: right,
    )[#unbreak-name(name)],
    table.hline(start: 0, end: 5),
  )
}

#let align-function = align

#let per-line(align: center, indent: 1fr, force-indent: false, ..values) = {
  let result = ()
  for value in values.pos() {
    let rule = false
    if type(value) in (array, dictionary) {
      let data = fetch-field(
        value,
        ("value*", "when-rule", "when-present", "rule"),
        default: (when-present: "always", when-rule: "always", rule: array.all),
        hint: "линии",
      )
      assert(
        not (data.when-rule != "always" and data.when-present != "always"),
        message: "Должно быть выбрано только одно правило пояивления when-rule или when-present",
      )
      if data.when-rule != "always" {
        rule = data.when-rule
      }
      if data.when-present != "always" {
        rule = (data.rule)((data.when-present,).flatten(), elem => elem != none)
      }
      if data.when-rule == "always" and data.when-present == "always" {
        rule = true
      }
      value = data.value
    } else {
      rule = value != none
    }
    if rule {
      result.push(value)
    }
  }

  if result != () {
    align-function(align)[
      #grid[#for elem in result { [#elem \ ] }]
    ]
  }
  if force-indent or result != () {
    v(indent)
  }
}

#let if-present(rule: array.all, indent: v(1fr), ..targets, body) = {
  assert(
    rule in (array.all, array.any),
    message: "Правило сравнения указано неверно, должно быть array.all или array.any",
  )
  let check = (target => target != none)
  if rule(targets.pos(), check) {
    body
    indent
  }
}

#let approved-field(supervisor) = {
  if supervisor.name != none [
    #detailed-sign-field(
      "Научный руководитель",
      supervisor.name,
      supervisor.position,
      supervisor.year,
    )
  ]
}

#let agreed-field(agreed-by) = {
  if agreed-by.name != none [
    #detailed-sign-field(
      "Согласовано",
      agreed-by.name,
      agreed-by.position,
      agreed-by.year,
    )
  ]
}

#let approved-and-agreed-fields(supervisor, agreed-by) = {
  if-present(
    rule: array.any,
    supervisor.name,
    agreed-by.name,
  )[
    #grid(
      columns: (1fr, 1fr),
      align: (left, right),
      gutter: 15%,
      approved-field(supervisor), agreed-field(agreed-by),
    )
  ]
}
