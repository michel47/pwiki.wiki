#

# Daily Routine :
date=$(date +%Y-%m-%d)

commit_msg()
{
qm=$(git status -v -uno | ipfs add -Q -pin=false)
msg=$(cat <<EOM
daily check-in $qm ($date)
top: $gittop
`git status -s -b -uno --ignore-submodules=untracked`
parent: $gitid
`git --no-pager status -v -b --ignore-submodules=untracked | grep -e '^index ' | sed -e 's/^index/ /'`
changes: http://localhost:8080/ipfs/$qm
EOM
)
}
# ---------------------------------------------------------------------
cd $HOME/pwiki
git pull
gittop=$(git rev-parse --show-top-level)
gitid=$(git rev-parse --short HEAD)
git add index.md notes.md ideas.md mywiki.md
commit_msg
echo "msg: |-"
echo "$msg" | sed -e 's/^/  /'
echo '.'
git commit -a -m "$msg"

# --------------------------
git add today.md WIP.md WAWOI.md PoR.md AItems.md Tasks.md
commit_msg
echo "msg: |-"
echo "$msg" | sed -e 's/^/  /'
git commit -a -m "$msg"

git add ThisWeekAdmin.md CaptainJournal.md
commit_msg
echo "msg: |-"
echo "$msg" | sed -e 's/^/  /'
git commit -a -m "$msg"

git upgrade.md healing.md backlog.md pmjournal.md steps.md
commit_msg
echo "msg: |-"
echo "$msg" | sed -e 's/^/  /'
git commit -a -m "$msg"
# --------------------------
git push

# ---------------------------------------------------------------------
cd $HOME/pwiki/GitJournal
git pull
gittop=$(git rev-parse --show-top-level)
gitid=$(git rev-parse --short HEAD)
git add mynotes.md
commit_msg
echo "msg: |-"
echo "$msg" | sed -e 's/^/  /'
git commit -a
git push

cd $HOME/repo/gitea/journal
git pull
gittop=$(git rev-parse --show-top-level)
gitid=$(git rev-parse --short HEAD)
git add PAItems.md PLedger.md PNotes.md Bills.md
commit_msg
echo "msg: |-"
echo "$msg" | sed -e 's/^/  /'
git commit -a -m "$msg"

