#let colored-structure = true

#let uzl-green = cmyk(100%, 0%, 20%, 78%)
#let structure-color = if colored-structure { uzl-green } else { black }

#let months = (
  "Januar",
  "Februar",
  "März",
  "April",
  "Mai",
  "Juni",
  "Juli",
  "August",
  "September",
  "Oktober",
  "November",
  "Dezember",
)
#let fmt-date(d) = [#d.day(). #months.at(d.month() - 1) #d.year()]
