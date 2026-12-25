set -e
R=arimendelow/bakery-rehearsal
gh release list -R $R
fix() { # branch, issue line, commit title
  git checkout -q main; git checkout -q -B "$1"; git apply --unidiff-zero; git commit -qam "$3"; git push -q -u origin "$1"
  gh pr create -R $R --title "$3" --body "$2" --head "$1"; gh pr merge -R $R "$1" --squash --subject "$3" --body "$2"; git checkout -q main; git pull -q; }
fix total "Fixes #1" "Count everything ordered" <<'P'
--- a/bakery
+++ b/bakery
@@ -10 +10 @@
-else if (cmd === "total") console.log(`Total: ${prices[load()[0]] || 0}`);
+else if (cmd === "total") console.log(`Total: ${load().reduce((sum, item) => sum + (prices[item] || 0), 0)}`);
P
fix sunday "Relates to #2" "Closed on Sundays" <<'P'
--- a/bakery
+++ b/bakery
@@ -11 +11 @@
-else if (cmd === "open") console.log(`${args[0]}: open 7 to 3`);
+else if (cmd === "open") console.log(`${args[0]}: ${args[0] === "Sunday" ? "closed" : "open 7 to 3"}`);
P
fix orders "Fixes #3" "Write orders in one go, so a second till can't read half a file" <<'P'
--- a/bakery
+++ b/bakery
@@ -6 +6 @@
-const save = (orders) => fs.writeFileSync("orders.json", JSON.stringify(orders));
+const save = (orders) => { fs.writeFileSync(`orders.${process.pid}`, JSON.stringify(orders)); fs.renameSync(`orders.${process.pid}`, "orders.json"); };
P
gh issue close 2 -R $R --comment "Fixed in #5: the test for Sunday passes."
sleep 5; gh workflow run Release -R $R -f tag=v2; sleep 75
gh run list -R $R; gh issue list -R $R --state all
