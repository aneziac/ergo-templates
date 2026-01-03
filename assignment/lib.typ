#let assignment(
  title,
  author,
  date,
  doc,
  box: false,  // whether to include a box around the document title
) = context {
  set document(title: title, author: author)
  set enum(numbering: "a)")
  set page(
    paper: "us-letter",
    header: context {
      if counter(page).at(here()).first() != 1 {
        grid(
          columns: (auto, 1fr, auto),
          align(left)[#smallcaps[
            #text(fill: text.fill, weight: "extrabold")[#title]
          ]],
          [],
          align(right)[#smallcaps[
            #text(fill: text.fill, weight: "extrabold")[#author]
          ]]
        )

        line(length: 100%, stroke: text.fill)
      }
    },
    footer: context {
      let page_number = counter(page).at(here()).first()
      let total_pages = counter(page).final().last()
      align(center)[#smallcaps[
        #text(weight: "extrabold", fill: text.fill)[Page #page_number of #total_pages]
      ]]
    },
    margin: (top: 1.75cm, bottom: 1.5cm, left: 1.5cm, right: 1.5cm)
  )

  let box_color = none
  if (box) {
    box_color = text.fill
  }

  block(
    width: 100%,
    inset: 8pt,
    stroke: box_color,
    breakable: false,
    stack(
      dir: ttb,
      align(center, text(25pt)[
        *#title*
      ]),
      v(20pt),
      align(center + horizon, text(15pt)[
        #author $dash.em$ #date.display("[month repr:long] [day], [year]")
      ]),
    )
  )

  doc
}
