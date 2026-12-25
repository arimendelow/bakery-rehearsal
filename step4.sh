set -e
R=arimendelow/bakery-rehearsal
git checkout -q main; git pull -q; git checkout -q -B sunday-any-case
sed -i '' 's/args\[0\] === "Sunday"/args[0].toLowerCase() === "sunday"/' bakery
sed -i '' "s/github.event.workflow_run.event != 'pull_request')/!contains('pull_request merge_group', github.event.workflow_run.event))/" .github/workflows/see-it-working.yml
git diff --stat; git add bakery .github; git commit -qm "Closed on Sundays, however it's typed"; git push -q -u origin sunday-any-case 2>/dev/null
gh pr create -R $R --title "Closed on Sundays, however it's typed" --body "Relates to #2" --head sunday-any-case
sleep 6; gh pr merge sunday-any-case -R $R --squash --subject "Closed on Sundays, however it's typed" --body "Relates to #2"
gh issue close 2 -R $R --comment "Fixed again, for any spelling."
sleep 3; gh workflow run Release -R $R -f tag=v3 --ref main; sleep 60
gh run list -R $R --limit 3; gh issue list -R $R --state all --json number,state,title,labels,assignees -q '.[]|"#\(.number) \(.state) \(.title) \([.labels[].name]) \([.assignees[].login])"'
n=$(gh issue list -R $R --label see-it-working --json number -q '.[0].number'); gh issue view $n -R $R --json body -q .body
