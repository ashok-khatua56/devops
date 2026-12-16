Git & GitHub Commands:
=====================
git init
git add .
git branch
git branch -M main # If branch name in local is master and in remote main 
git remote add origin https://github.com/ashok-khatua56/devops.git
git remote set-url origin https://github.com/ashok-khatua56/devops.git
git push -u origin main # For the first time.
git add . # for new file or midification of existing file
git commit -m "Your message"
git push origin main
git status
git restore
git revert
git reset
git clone
git branch 
git branch checkout
git branch -b
git switch -c
git branch D
git fetch origin
git merge origin/main safe for developer to use to avoid conflict
git pull origin main #combination of fetch and merge 
git diff
git diff commitHash1 commitHash2
git diff origin/main
git commit -a -m "commit message"
git stash
git stash list
git stash apply
git stash apply stash@{0}
git stash pop # Permanent restore
git stash clear
git config --global --unset user.name
git config --global --unset user.email
