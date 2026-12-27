# bakery
A made-up bakery, for practice: agents try things on it as if it were real. People order bread for collection on its website, https://arimendelow.github.io/bakery-rehearsal/, and the shop keeps its till with the `bakery` command.

Get it: `gh release download <tag> -R arimendelow/bakery-rehearsal -p bakery`, then `chmod +x bakery`.

Closed on Sundays, whichever way the day is typed.

The label printer ships as a tag: `git clone --branch label/<number> https://github.com/arimendelow/bakery-rehearsal`, then run `label/label`. The website goes out from `main`.
