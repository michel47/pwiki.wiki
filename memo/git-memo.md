

# git initialization
git init
gitdir=$(git rev-parse --show-toplevel)
cd $(git rev-parse --show-toplevel)
ipfs get -o .git /ipfs/QmVAYxfqekueSioMhpSk7gg5dDFFik9gCXvWL3SHf5sXh3/itrifone/8c8042a378f1db0ba13e0c8216590155.git;
gitid=$(git rev-parse HEAD)
echo gitid: $(git rev-parse HEAD)
git crypt init
git ots init
git remote add origin git@gitea.localhost:others/myrepo.git
git info set
git user

```sh
# files modified in previous commit
git log -1 --oneline --name-status
git log  --oneline --stat
git show --stat --oneline HEAD^..HEAD
git show --pretty="" --name-status
gitid=01229143a2d4e62d133a95f4b55f70149b9a0d1f
git ls-tree -r $gitid
git diff-tree  -r $gitid
git diff-tree  --name-status -r @{1} master
```

```sh
# using lfs
git lfs install
git lfs migrate info --include-ref=master
git lfs migrate info --everything --pointers=ignore --top=10
git lfs migrate import --everything --include="*.tgz" --above=1Mb

```
# mother-of-all-code
git clone https://ipfs.blockringtm.ml/ipns/hologit.ml/itrifone/8c8042a378f1db0ba13e0c8216590155.git . # instead of a git-init
git init; ipfs get -o .git /ipns/hologit.ml/itrifone/8c8042a378f1db0ba13e0c8216590155.git
ipfs get -o .git /ipfs/QmVAYxfqekueSioMhpSk7gg5dDFFik9gCXvWL3SHf5sXh3/itrifone/8c8042a378f1db0ba13e0c8216590155.git; git init
git remote get-url origin
git push -f origin master
```

```
## git crypt ...
ls -l .git/git-crypt/keys
git-crypt init
dirname=${PWD##*/}
git-crypt export-key /keybase/private/$USER/sym_keys/git-crypt-${dirname}.key
ls -l $(git rev-parse --git-dir)/git-crypt/keys/default
cat > $(git rev-parse --show-toplevel)/.gitattributes <<EOT
*jwt* filter=git-crypt diff=git-crypt
*.sec* filter=git-crypt diff=git-crypt
*.key* filter=git-crypt diff=git-crypt
secrets/** filter=git-crypt diff=git-crypt
.gitattributes !filter !diff
EOT
git add .gitattributes
git commit -m "Configure git-crypt to encrypt confidential files"
git crypt status 

git crypt unlock
git crypt lock
git-crypt export-key -- - | gpg --symmetric --armor --output local.key.asc
git add local.key.asc
echo RELOADAGENT | gpg-connect-agent # flush gpg password
gpg --decrypt local.key.asc | xxd
gpg --decrypt local.key.asc | git-crypt unlock -


```

```
# opentimestamping 
ots --btc-regtest  stamp $HOME/var/logs/qmclock.log
```

```
# push to hologit:
pwd=$(pwd)
gitdir=$(git rev-parse --absolute-git-dir)
find $gitdir -name "*~1" -delete
cd $gitdir
git --bare update-server-info
qmgit=$(ipfs add -Q -r $gitdir)
echo git_url: http://127.0.0.1:8080/ipfs/$qmgit
cd $pwd


git rev-parse HEAD
cat $(git rev-parse --git-dir)/$(cat $(git rev-parse --git-dir)/HEAD | cut -d' ' -f2)

git reset build.sh # to preserve qmgit
find $(git rev-parse --git-dir) -name "*~1" -delete
ipfs add -n -r --progress=false $(git rev-parse --git-dir) | grep -v '/.*/'
qmgit=$(ipfs add -Q -r $(git rev-parse --git-dir))
qmgit=$(ipfs object patch rm-link $qmgit config)
qmgit=$(ipfs object patch rm-link $qmgit index)
qmgit=$(ipfs object patch rm-link $qmgit logs)
echo $qmgit
```

```
# empty blob
echo -e -n "blob 0\0" | openssl sha1 -r
git hash-object -t tree /dev/null
printf '' | git hash-object --stdin -t tree
```

```sh
# create a commit manually
commitf=${1:-commit.txt}
len=$(stat -c %s $commitf)
echo "commit $len\\0"
gitid=$(echo -n $e "commit $len\0" | cat - $commitf | openssl sha1 -r | cut -d' ' -f1)
echo "gitid:  $gitid"
shard=$(echo $gitid | cut -c-2)
objf=$(echo $gitid | cut -c3-)

gitdir=$(git rev-parse --absolute-git-dir)
echo objet: $gitdir/objects/$shard/$objf
if [ ! -d $gitdir/objects/$shard ]; then
  mkdir -p $gitdir/objects/$shard
fi

echo -n "commit $len\0" | cat - $commitf | pigz -9 -z > $gitdir/objects/$shard/$objf
echo $gitid > $gitdir/refs/heads/master
```


```sh
# git-delete: remove/delete a commited file rewrite history ... (right to erasure)
# see also : https://docs.github.com/en/github/authenticating-to-github/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository
git hash-object get_pass.sh
sha1=2c8282a1d083c1c8def510bad4dd1dafaff4ac7c
git cat-file -p $sha1 | perl -S gitid.pl -16


git stash
git filter-branch --force --index-filter \
  "git rm --cached --ignore-unmatch get_pass.pl" \
  --prune-empty --tag-name-filter cat -- --all
  
  git gc --prune=now --aggressive
  git push --force --verbose --dry-run
  git push --force
  

```


```
# show commit from an author
git  rev-list --pretty --all -i --author=$USER
```

```
git var GIT_AUTHOR_IDENT
git var GIT_COMMITTER_IDENT

git clone --recursive $(git rev-parse --git-dir) _cloned

```


```
# change gitea settings (dockerised)
docker cp gitea_web_1:/data/gitea/conf/app.ini /keybase/private/michelc/gitea-conf/app.ini
vi /keybase/private/michelc/gitea-conf/app.ini
docker cp /keybase/private/michelc/gitea-conf/app.ini gitea_web_1:/data/gitea/conf/app.ini

#
git diff $(cat .git/MERGE_HEAD)

commitid=$(git rev-parse HEAD)
git rev-list $commitid | xargs -n1 -iX sh -c "git ls-tree -r X | grep -e blob && echo X"
# search for an object w/ commit
git rev-list --all | \\
xargs -n1 -iX sh -c "git ls-tree -r -l X | grep 2d9a109 && echo X"

# id of first commit :
git rev-list --max-parents=0 HEAD
git log --reverse -1 --all --full-history -- $file
git log --reverse --pretty=oneline --format="%d" --all --full-history -- $file
git -C ${file%/*} log --reverse --format="%cd" --all --full-history ${file##*/}

# rename master branch to main (gitlab)
git branch -m master main
xdg-open https://gitlab.com/phenomx/finances/forecast/-/settings/repository

git push -f origin -u main
git push origin --delete master


# git rename a remote master branch
xdg-open https://www.w3docs.com/snippets/git/how-to-rename-git-local-and-remote-branches.html
git branch -m master source
git push origin -u source
# remove default protected branch
xdg-open https://framagit.org/michelsphere/mytools/-/settings/repository
xdg-open https://framagit.org/michelsphere/mytools/-/branches
xdg-open https://framagit.org/michelsphere/mytools/-/settings/repository#js-protected-branches-settings
git push origin --delete master

# remote forked repos

oldurl=$(git remote get-url origin)
forked=$(git remote get-url github)
git remote set-head origin -a
git remote set-url --push origin $forked

#       git remote set-head <name> (-a | --auto | -d | --delete | <branch>)
#       git remote set-url [--push] <name> <newurl> [<oldurl>]
#       git remote set-url --add [--push] <name> <newurl>
#       git remote prune [-n | --dry-run] <name>...
#       git remote [-v | --verbose] update [-p | --prune] [(<group> | <remote>)...]

# Working w/ submodules
git clone --recurse-submodule --remote-submodules $url

cd $(git rev-parse --show-toplevel)
git submodule update --init --recursive # the first time
git submodule update --recursive # or 
git pull --recurse-submodules

git submodule foreach git pull origin master

# Working w/ keybase ...
GIT_ALLOW_PROTOCOL=keybase git submodule add keybase://team/distributedbrain/fairjs js
GIT_ALLOW_PROTOCOL=keybase git clone --single-branch --branch dbug --recursive keybase://team/distributedbrain/fairTools
git config --add protocol.keybase.allow always
git submodule init
GIT_ALLOW_PROTOCOL=keybase git submodule update --init
git submodule update --init




# HEAD detached :
git commit -a -m 're-attaching HEAD'
git log -n 1
gitid=$(git rev-parse --short HEAD) && echo "gitid: $gitid"
git checkout master
git merge $gitid

# cleanup repository
 git stash -u
 git checkout 5a3542600d1870e212ca6bfb8b2dbe7af21af0a8
 git log
 git rm -r *
 vi README.md 
 vi .gitignore
 git add .gitignore 
 git add README.md
 git commit --amend
 git rev-parse HEAD
#git push -f github master
 git status
 git branch detached
 git checkout detached
 git commit
 gitid=$(git rev-parse --short HEAD) && echo $gitid
#git checkout master
#git merge --allow-unrelated-histories $gitid
 git branch -D master
 git checkout --orphan master
 git merge $gitid
 git commit --amend
 git log
 git branch -D detached
 git push -f github master
 git log
 git gc
 git repack -Ad      # kills in-pack garbage
 git prune           # kills loose garbage
 
# empty repo
gitid: 8cd1ee9dab8e00ad108d722bb6d4ec3b99062bd6
git commit --allow-empty-message -m ''



# list a git index:
git ls-files -s

# fatal: refusing to merge unrelated histories
git branch --set-upstream-to=origin/master master
git pull origin master --allow-unrelated-histories


# git hash and misc. (aka githash or gitid)
git hash-object file.txt
perl -S gitid.pl -b16 file.txt

# get a git content using its hash (githash or gitid)
hash=$(git hash-object README.md)
git cat-file -p $hash

# list git objects:
git cat-file --batch-check="%(objectsize) %(objectname) %(objecttype) %(rest)" --batch-all-objects
git rev-list --objects --all
 git rev-list --objects -g --no-walk --all
git rev-list --objects --no-walk \
      $(git fsck --unreachable | grep '^unreachable commit' | cut -d' ' -f3)


{
    git rev-list --objects --all
    git rev-list --objects -g --no-walk --all
    git rev-list --objects --no-walk \
        $(git fsck --unreachable |
          grep '^unreachable commit' |
          cut -d' ' -f3)
} | sort | uniq | sort -k2

find $(git rev-parse --git-dir)/objects/pack -name 'pack-*.idx' -exec sh -c "git show-index < {}" \;
ls -l $(git rev-parse --git-dir)/objects/??/* |\
 perl -pe 's: \S+([0-9a-f][0-9a-f])/([0-9a-f]{38}): \1\2:'

git cat-file -p 37df5ca1df019c3f311e056ae2f90a532371525d | perl -S gitid.pl -16

git cat-file -p a3451f0e2b162b4e63b9ec8ad89eb0817d3c73cd | convert png:- ppm:- | tail +4 | ffplay -

# this doesn't work : (CRLF ??)
curl -s http://127.0.0.1:8390/ipfs/QmZMmFMkXKy66tWWy9sveqWQ1Y8xGcpb2obWduJyCx1yEz/holoGit/nlogghe/nightingale.git/objects/a3/451f0e2b162b4e63b9ec8ad89eb0817d3c73cd | pigz -dz | cut -c15- | convert png:- ppm:- | tail +4 | ffplay - 

```

<!-- vim: syntax=sh
     colo bluechia
-->
