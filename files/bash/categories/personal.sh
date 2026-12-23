##
# env. settings for personal machines
#

# env. variables ------------------------------------------------------------

export FH_HOME=~/Code/farmhouse

# aliases --------------------------------------------------------------

alias fh="$FH_HOME"/target/build/cli/fh/bin/fh
alias fhsh=fh-shell

# functions ------------------------------------------------------------

function fh-shell() {
  # get the name of a random shell pod
  local POD="$(kubectl -n shell get pods -o name | shuf | head -1)"

  if [[ "$POD" == "" ]]; then
    echo "Error: Couldn't find a shell pod" >&2
    return 1
  fi

  # spawn a shell
  kubectl exec -it -n shell "$POD" -- bash -l -c 'cd /mnt/download/trash; bash'
}
