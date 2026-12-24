#import "@preview/touying:0.7.4": *
// slide theme
#import themes.simple: *
// for numbering slides
#import "@preview/numbly:0.1.0": numbly
// for category theory diagrams
#import "@preview/fletcher:0.5.7" as fletcher: diagram, edge, node

// flecher binding for touring
#let diagram = touying-reduce.with(fletcher)

// a speech-bubble callout, with a triangular tail pointing away from the
// block's center at `angle` (0deg = right, 90deg = up, counterclockwise,
// same convention as `calc.cos`/`calc.sin`)
#let speech-bubble(
  body,
  fill: luma(230),
  radius: 4pt,
  inset: 15pt,
  tail-length: 10pt,
  tail-width: 16pt,
  angle: 180deg,
) = context {
  let content-block = block(fill: fill, inset: inset, radius: radius, body)
  let size = measure(content-block)
  let hw = size.width / 2
  let hh = size.height / 2
  let dir = (calc.cos(angle), calc.sin(angle))
  // distance from the center to the rectangle's boundary along `dir`
  let t = if dir.at(0) == 0 {
    hh / calc.abs(dir.at(1))
  } else if dir.at(1) == 0 {
    hw / calc.abs(dir.at(0))
  } else {
    calc.min(hw / calc.abs(dir.at(0)), hh / calc.abs(dir.at(1)))
  }
  let base-center = (t * dir.at(0), t * dir.at(1))
  let perp = (-dir.at(1), dir.at(0))
  let apex = (
    base-center.at(0) + dir.at(0) * tail-length,
    base-center.at(1) + dir.at(1) * tail-length,
  )
  let base1 = (
    base-center.at(0) + perp.at(0) * tail-width / 2,
    base-center.at(1) + perp.at(1) * tail-width / 2,
  )
  let base2 = (
    base-center.at(0) - perp.at(0) * tail-width / 2,
    base-center.at(1) - perp.at(1) * tail-width / 2,
  )
  // convert from center-origin/y-up math coords to top-left-origin/y-down
  let to-screen(p) = (hw + p.at(0), hh - p.at(1))
  let pts = (to-screen(apex), to-screen(base1), to-screen(base2))
  let min-x = calc.min(..pts.map(p => p.at(0)))
  let min-y = calc.min(..pts.map(p => p.at(1)))
  box(width: size.width, height: size.height, {
    place(top + left, content-block)
    place(
      top + left,
      dx: min-x,
      dy: min-y,
      polygon(fill: fill, ..pts.map(p => (p.at(0) - min-x, p.at(1) - min-y))),
    )
  })
}

// tint colors for boxes and for the nodes of figures
#let box-fill-gray = rgb("#EDEDED")
#let box-fill-blue = rgb("#E3ECF8")

// a light-tinted box for highlighting a definition or a key formula
#let defbox(body) = block(
  fill: box-fill-gray,
  inset: (x: 0.9em, y: 0.6em),
  radius: 4pt,
  width: 100%,
  body,
)

// a remark in small gray print
#let smallnote(body) = block(above: 0.9em, below: 0pt, text(0.75em, fill: luma(110), body))

// titled boxes side by side (each given as `(title, body)`), all as tall as
// the tallest one. The height is measured up front, because `height: 100%`
// in a grid cell resolves against the whole remaining slide and overflows
#let label-row(gutter: 1em, ..boxes) = layout(size => {
  let items = boxes.pos()
  let col-w = (size.width - gutter * (items.len() - 1)) / items.len()
  let make(item, h: auto) = block(
    fill: box-fill-gray,
    radius: 4pt,
    inset: 0.8em,
    width: col-w,
    height: h,
    // boxes shorter than `h` keep their text at the top
    align(top + left)[
      #text(weight: "bold", item.at(0))
      #v(0.35em)
      #item.at(1)
    ],
  )
  let h = calc.max(..items.map(item => measure(make(item)).height))
  grid(
    columns: (col-w,) * items.len(),
    column-gutter: gutter,
    ..items.map(item => make(item, h: h)),
  )
})

// show only a part of an image, scaled up to `width` (and shrunk further to
// fit `height`, if given). `x`/`y` are the start/end fractions of the region.
// The caller passes the image data, so that the path is resolved there:
// `crop(read("../assets/foo.png", encoding: none), y: (0, 0.5))`
#let crop(src, x: (0, 1), y: (0, 1), width: 100%, height: auto) = layout(size => {
  let natural = measure(image(src))
  let region-w = natural.width * (x.at(1) - x.at(0))
  let region-h = natural.height * (y.at(1) - y.at(0))
  let resolve(len, full) = if type(len) == ratio { full * len } else { len.to-absolute() }
  let scale = resolve(width, size.width) / region-w
  if height != auto {
    scale = calc.min(scale, resolve(height, size.height) / region-h)
  }
  block(
    width: region-w * scale,
    height: region-h * scale,
    clip: true,
    // the slide body is vertically centered, so pin the oversized image to
    // the top-left corner before shifting the wanted region into view
    align(top + left, move(
      dx: -natural.width * x.at(0) * scale,
      dy: -natural.height * y.at(0) * scale,
      box(
        width: natural.width * scale,
        height: natural.height * scale,
        image(src, width: 100%, height: 100%),
      ),
    )),
  )
})

// a booktabs-style table: no vertical rules, three horizontal rules (top,
// below the header row, bottom), and zebra-striped body rows
#let modern-table(columns: auto, align: auto, inset: (x: 1.1em, y: 0.6em), ..args) = {
  let n = if type(columns) == array { columns.len() } else { columns }
  let cells = args.pos()
  // the header row is set apart by a bit of extra height, not by bold text
  let header-inset = (x: inset.x, y: inset.y * 1.15)
  table(
    columns: columns,
    align: align,
    stroke: none,
    inset: inset,
    fill: (x, y) => if y == 0 { none } else if calc.rem(y, 2) == 1 { luma(242) } else { luma(252) },
    table.hline(stroke: 0.8pt + luma(200)),
    ..cells.slice(0, n).map(c => table.cell(inset: header-inset, c)),
    table.hline(stroke: 0.5pt + luma(220)),
    ..cells.slice(n),
    table.hline(stroke: 0.8pt + luma(200)),
  )
}

// section-divider slide for level 1 headings, using a lighter weight than
// the theme's default `weight: "bold"`
#let my-new-section-slide(config: (:), body) = centered-slide(config: config, [
  #text(1.4em, weight: "regular", utils.display-current-heading(level: 1))
  #body
])

// apply this in each slide file via `#show: my-theme`
#let my-theme(body) = {
  // use a thinner Noto Sans (gothic) font
  set text(font: "Noto Sans CJK JP", weight: "light")
  // set slide numbering style
  // the title page uses `#title-slide`, independent of the heading tree,
  // so level 1 and level 2 headings are free to number normal chapters/sections
  set heading(numbering: numbly("{1}.", "{1}.{2}."))
  show: simple-theme.with(
    // aspects ratio for slides, default is 16:9
    aspect-ratio: "16-9",
    config-common(
      // set handout mode for printing, default is false
      // you can select the sub slides where you want to show in handout mode
      // e.g.
      // ```
      // // Keep only the first subslide (useful for "before" snapshots)
      // config-common(handout: true, handout-subslides: 1)
      // Keep the first and last subslides
      // config-common(handout: true, handout-subslides: (1, -1))
      // // Keep a range expressed as a string (same syntax as `only`/`uncover`)
      // config-common(handout: true, handout-subslides: "1-2")
      // ```
      // cf. https://touying-typ.github.io/docs/tutorials/dynamic/handout
      handout: false,
      // use a lighter weight than the theme's default `weight: "bold"`
      new-section-slide-fn: my-new-section-slide,
      // touying's default recolors `*strong*` text with the primary color;
      // keep bold text in the normal text color instead
      show-strong-with-alert: false,
    ),
    // the theme's own per-slide init hard-codes `size: 25pt`, overriding any
    // outer `set text(size: ...)`, so it must be overridden here instead
    config-methods(init: (self: none, body) => {
      set text(size: 20pt)
      // vertically center each slide's content instead of pinning it to
      // the top; horizontal stays `left` so list markers/body text don't
      // get the centered-list-grid disconnect (see memory)
      set align(left + horizon)
      body
    }),
    // content shown at the top of every slide created by a level 2 heading;
    // overrides the theme's default `weight: "bold"` with a lighter weight.
    // explicitly pinned to the top (overriding the ambient `horizon` set
    // above) so only the body below it centers in the remaining space,
    // instead of the preamble+body group centering together
    subslide-preamble: align(top + left, block(
      below: 1.5em,
      text(1.2em, weight: "regular", utils.display-current-heading(level: 2)),
    )),
    header: [
      // show current section (level: 1) in the header
      #text(gray, utils.display-current-heading(level: 1))
    ],
    // show progress bar in the footer
    // cf. https://touying-typ.github.io/docs/tutorials/progress/counters#progress-bar
    footer: self => utils.touying-progress(ratio => {
      // ratio is a float between 0.0 and 1.0
      box(width: ratio * 100%, height: 4pt, fill: self.colors.primary)
    }),
    footer-right: none,
  )
  body
}

