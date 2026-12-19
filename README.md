# AgentWatch for Homebrew

[Website and playground](https://susithd.github.io/agentwatch-site/) · [npm package](https://www.npmjs.com/package/agentwatch-local)

On macOS with Git installed, run

```sh
brew tap susithd/agentwatch
brew install susithd/agentwatch/agentwatch
aw dashboard-demo
```

If Homebrew requires explicit trust, review [the formula](Formula/agentwatch.rb) and run `brew trust --formula susithd/agentwatch/agentwatch` before installing. Use one installation method at a time to avoid competing `aw` commands.

Open the private link printed by the demo. Press Ctrl+C to stop. Run `aw workspace` to review trusted local checkouts. To uninstall, run `brew uninstall agentwatch` and `brew untap susithd/agentwatch`. Your local workspace data stays on disk.

This tap downloads the official 0.8.2 npm archive, checks its SHA-256 digest and installs locked runtime dependencies with lifecycle scripts disabled. AgentWatch is proprietary beta software. Local use is free. Redistribution requires written permission.
