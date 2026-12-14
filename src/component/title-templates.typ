#let title-template-factory(template, arguments-function) = {
  return (..arguments) => template(..arguments-function(..arguments))
}

#let custom-title-template(module) = {
  title-template-factory(module.template, module.arguments)
}

#let templates = {
  let result = (:)
  import "../title-templates/default.typ" as module
  result.insert("default", title-template-factory(
    module.template,
    module.arguments,
  ))
  result
}
