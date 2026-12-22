#!/bin/bash
# Creates or updates the repo's labels. Safe to run again (--force updates).
# Needs gh logged in. See docs/contributing/tasks-and-issues.md.
#
#   ./setup-labels.sh

set -euo pipefail

label() {
    gh label create "$1" --color "$2" --description "$3" --force
}

label bug "d73a4a" "Something isn't working"
label documentation "0075ca" "Improvements or additions to documentation"
label enhancement "a2eeef" "New feature or request"
label setup "bfd4f2" "Repo, checks, CI and deployment"
label site "5319e7" "Public pages, design and translations"
label payments "1d76db" "Orders, tickets, Stripe and emails"
label accounts "fbca04" "Login and participant pages"
label event-day "f9d0c4" "Admin, check in and exports"
label needs-decision "d93f0b" "Petya needs to decide before work starts"
label owner "e99695" "Only Petya can do it: settings, accounts, legal texts"
label learn "0E8A16" "The Explanation in the PR goes deepest here"
label later "c5def5" "Wanted, but not now"
