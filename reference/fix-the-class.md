# Fix the class, not the case

A reported defect — one ticket, one file, one screen — is usually one instance of a rule that is
missing or wrong. Fixing the reported line closes the ticket and leaves the siblings live. The one
place this rule is written; `feature`, `lean-plan`, `refactor` and `strata-diff-review` point here.

## When

Any change that repairs something wrong — behaviour, data, a documented fact — at every tier,
`trivial` included. **Not** for a cosmetic edit (a typo in prose, a rename that repairs nothing, formatting) or for new
behaviour: nothing is broken, so there is no class to look for.

## The four steps

1. **Root cause** — which rule or layer let this happen, not the line where it surfaced. Several
   places repeating the same wrong logic usually means the rule has no single home.
2. **Extent, as a number** — search for every place with the same cause: the code, and stored data
   or neighbouring rules when the defect lives there. Search by the cause, not by the reported text:
   siblings carry other names. Write down the search and the count — `4 places`, or `1 place`.
3. **Fix all of them in this change, where the rule lives once.** Places with the same cause are the
   task, not extra scope — finding them and leaving them for the user to ask about is half a fix. No exception for one id, no new flag when
   correcting the rule is enough. With no shared home, fix each place, or make the home when that is
   the smaller diff.
4. **Check the class and its neighbours** — every place found, plus look-alikes that are right and
   must not change. Leave a guard (a test, a lint rule, a check over the data) that goes red if the
   class comes back, not only for the reported input.

## Limits

- **Minimum that closes the class.** This is not a licence to rewrite or to fix other defects seen on
  the way — list those.
- **Ask first** only when the class fix touches someone else's decision, money, production data or a
  public contract: show the count and the proposal. Until the answer, fix what was asked
  and list the rest.
- **An approved plan stays the agreement.** Count before the plan, so the approval covers the class. A
  place found later goes into the plan and is edited once the user agrees.
- **Urgent** — patch the case now, fix the class next in the same piece of work.
- A sibling left alone is **written down** — `file:line` and why — in the plan file, the branch state or
  the commit message (a plan that lives only in the chat is invisible to the reviewer). A live sibling
  with no written reason is an Important finding at branch close.

## What it looks like in a plan or a commit

> **Root cause:** each importer parses amounts itself; none strips the thousands separator.
> **Extent:** 3 places (`grep -rn 'float(' src/`: 5 hits, 2 parse a ratio and are right).
> **Class check:** one `parse_amount` used by all 3; a test per importer; the ratio tests unchanged.
