
split_and_push() {
    local branch_name="$1"
    # if git show-ref --verify --quiet "refs/heads/$branch_name"; then
    #     git branch -D "$branch_name"
    # fi
    # if git ls-remote --exit-code --heads origin "$branch_name" >/dev/null 2>&1; then
    #     git push origin --delete "$branch_name"
    # fi
    git subtree split --prefix=scientific-skills/"$branch_name" -b "$branch_name"
    git push origin "$branch_name"
}


# search
split_and_push paper-lookup
split_and_push literature-review
split_and_push bgpt-paper-search
split_and_push research-lookup
split_and_push market-research-reports

# dataset
split_and_push hugging-science
split_and_push database-lookup

# brainstorm
split_and_push scientific-brainstorming
split_and_push scientific-critical-thinking
split_and_push scholar-evaluation

# optimization
split_and_push pymoo
