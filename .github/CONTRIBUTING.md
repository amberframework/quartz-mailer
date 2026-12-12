# Contributing to Quartz Mailer

Thank you for helping. Quartz Mailer sends email from Crystal apps. Everyone, person or agent, follows the same steps. Follow the [Code of Conduct](CODE_OF_CONDUCT.md).

This repository uses the same contributor process as [Amber](https://github.com/amberframework/amber/blob/v2-dev/.github/CONTRIBUTING.md): every change starts from an issue, one person claims it, and the pull request links it.

## The steps

1. **Find or file an issue.** Questions go to [GitHub Discussions on Amber](https://github.com/amberframework/amber/discussions). Open an issue from a form once there is a defect or an agreed change. A typo or a broken link needs no issue: write `No issue: <why>` in the pull request description.
2. **Read the thread.** Read the issue, every comment, and its Development panel. If someone has claimed it, or an open pull request already fixes it, pick another issue or ask whether they want help.
3. **Claim it.** Comment `/claim` on a line of its own. A workflow assigns you, adds the `claimed` label and replies. When someone else holds the issue, it says who and changes nothing.
4. **Release it.** Comment `/release` on a line of its own when you stop. The workflow removes you and the label, and the issue is ready again. Your branch stays, and the next person may build on it with credit.
5. **Open a pull request** against `master` with `Closes #N` (or `Part of #N` when the issue has several items) in its description. The **Contributor process** check fails until it links an issue that carries the `claimed` label and is assigned to the pull request's author. It runs on every pull request. A person decides the merge.

## Run the checks before you push

```sh
shards-alpha install
crystal-alpha spec
```

## House style

- Crystal follows the official conventions, and `shard.yml` stays a package manifest.
- Every new dependency is pinned to an exact version and checked by hash.
- Write American English in code, comments, docs and commit messages.
- Describe what changed and how you checked it: paste the command and its result line.

## Security

Report a vulnerability privately as [SECURITY.md](../SECURITY.md) describes, never in a public issue.
