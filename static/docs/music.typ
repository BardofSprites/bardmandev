#set page(
    width: 1300pt,
    height: 1050pt,
    fill: rgb("#000000"),
    margin: 40pt,
)
#set text(fill: white, font: "Liberation Mono", size: 20pt)

#text(size: 32pt, weight: "regular")[Bardman's 5x5 Album profile]
#linebreak()
#text(size: 16pt, weight: "regular")[Assembled in no particular order]
#v(20pt)

#let cols = ("1", "2", "3", "4", "5")
#let rows = ("A", "B", "C", "D", "E")
#let cell-size = 130pt
#let gap = 30pt
#let row-heights = (20pt,) + (cell-size,) * rows.len()

#let row1 = (
    "Ryuichi Sakamoto+Alva Noto - Insen (reMASTER) (2005).jpg",
    "Кино - Группа крови (1988).jpg",
    "Молчат Дома - Этажи (2018).jpg",
    "Кино - Это не любовь (1998).jpg",
    "Masayoshi Tanaka - Brasilian Skies (1978).jpg",
)

#let row2 = (
    "Choir of the Vatopedi Fathers - Thia Litourgia (2007).jpg",
    "rei harakami - lust (2005).jpg",
    "Хор братии Валаамского Монастыря - Торжество Православия (2002).jpg",
    "Хор братии Валаамского Монастыря - Северный Афон (1995).jpg",
    "Tatsuro Murakami - Mita Koyama-cho (2025).jpg",
)

#let row3 = (
    "Himiko Kikuchi - Flying Beagle (1987).jpg",
    "Casiopeia - Mint Jams (1982).png",
    "Kingo Hamada - Midnight Cruisin (1982).jpg",
    "Nujabes - Impression (2004).jpg",
    "Venetian Snares - Traditional Synthesizer Music (2016).png"
)
#let row4 = (
    "haircuts for men -  壊滅悲しみ (2016).jpg",
    "Daft Punk - Discovery (2001).jpg",
    "c418 - Minecraft Volume Beta (2013).jpg",
    "Ακολουθίες 'Ορθρος - Χορός Αγιορειτών Πατερων (2004).jpg",
    "Angine de Poitrine - VolII (2026).jpg"
)
#let row5 = (
    "Radio head - OK Computer (1997).jpg",
    "Aphex Twin - Selected Ambient Works Volume II (Expanded Edition) (2024).jpg",
    "Nujabes+Shing02 - Luv(Sic) Hexalogy (2015).jpg",
    "Masayoshi Tanaka - SEYCHELLES (1976).jpg",
    "Смысловые галлюцинации - 3000 (2000).jpg"
)
#let images = (..row1, ..row2, ..row3, ..row4, ..row5)

#let cover(seed) = {
    let path = images.at(seed, default: none)
    if path != none {
        image(path, width: cell-size, height: cell-size, fit: "cover")
    } else {
        rect(
            width: cell-size,
            height: cell-size,
            fill: red,
            stroke: 2pt + blue,
        )[
            #align(center + horizon)[
                #circle(radius: 50pt, fill:black)[
                    #set align(center+horizon)
                    #text(size: 10pt, fill: white, weight: "bold")[album\ art]
                ]
            ]
        ]
    }
}

#let title-of(path) = {
    if path == none { none } else { path.replace(regex("\.[^.]+$"), "") }
}

#grid(
    columns: (auto, 1fr),
    gutter: 60pt,
    // left: the album grid with row/col headers
    grid(
        columns: (40pt,) + (cell-size,) * cols.len(),
        rows: row-heights,
        column-gutter: gap,
        row-gutter: gap,
        [], ..cols.map(c => align(center)[#text(size: 20pt)[#c]]),
        ..for (ri, r) in rows.enumerate() {
            (
                align(center + horizon)[#text(size: 20pt)[#r]],
                ..for (ci, c) in cols.enumerate() {
                    (cover(ri * cols.len() + ci),)
                }
            )
        }
    ),
    // right: one cell per album row, text centered vertically in each
    {
        set text(size: 13pt)
        set par(leading: 0.9em)
        for (ri, r) in rows.enumerate() {
            for (ci, c) in cols.enumerate() {
                let name = title-of(images.at(ri * cols.len() + ci, default: none))
                if name != none {
                    [(#r#c) #name]
                    linebreak()
                }
            }
            v(14pt)
        }
    }
)
#v(1fr)

#text(size: 15pt)[https://bardman.dev]
