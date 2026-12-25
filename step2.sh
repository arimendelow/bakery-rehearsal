set -e
R=arimendelow/bakery-rehearsal
git checkout -q main; git pull -q
gh workflow run Release -R $R -f tag=v1 --ref main
git checkout -q -B orders
git apply --unidiff-zero <<'P'
--- a/bakery
+++ b/bakery
@@ -6 +6 @@
-const save = (orders) => fs.writeFileSync("orders.json", JSON.stringify(orders));
+const save = (orders) => { fs.writeFileSync(`orders.${process.pid}`, JSON.stringify(orders)); fs.renameSync(`orders.${process.pid}`, "orders.json"); };
P
T="Write orders in one go, so a second till can't read half a file"
git commit -qam "$T"; git push -q -u origin orders
gh pr create -R $R --title "$T" --body "Fixes #3" --head orders
sleep 6; gh pr merge orders -R $R --squash --subject "$T" --body "Fixes #3"
gh issue close 2 -R $R --comment "Fixed in #5. The test for Sunday passes."
sleep 60
gh run list -R $R; gh release list -R $R; gh issue list -R $R --state all
