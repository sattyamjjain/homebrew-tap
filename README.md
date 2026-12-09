# sattyamjjain/tap

Homebrew formulae for [agent-airlock](https://github.com/sattyamjjain/agent-airlock), an
in-process contract layer and type-checker for AI agent tool calls.

```console
$ brew install sattyamjjain/tap/agent-airlock
$ airlock --help
```

Or `brew tap sattyamjjain/tap`, then `brew install agent-airlock`.

The formula installs the core package (Pydantic only) into its own virtualenv and uses
homebrew-core's `pydantic` formula. Optional extras are not installed: use
`pip install "agent-airlock[<extra>]"` for those. The formula's source of truth is
[`packaging/homebrew/agent-airlock.rb`](https://github.com/sattyamjjain/agent-airlock/blob/main/packaging/homebrew/agent-airlock.rb)
in the agent-airlock repository; security issues go to its
[security policy](https://github.com/sattyamjjain/agent-airlock/blob/main/SECURITY.md).
