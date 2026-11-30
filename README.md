# Combinado for Gemini CLI

Use your [Combinado](https://starthrop.com/en/combinado/) account from Gemini CLI: review your schedule, clients, quotes, work records, expenses, hours and money owed. Prepare draft quotes and organize your work by conversation.

This extension uses the same remote MCP server as the Combinado ChatGPT plugin and Claude connector. It does not run a local server or require an API key.

## Install

```bash
gemini extensions install https://github.com/starthrop-dynamics/combinado-gemini-extension
```

Restart Gemini CLI. When you use a tool that needs your account, complete OAuth in your local browser. You can also run `/mcp auth combinado` in Gemini CLI. Use the same email you use in Combinado, with your app signed in and synced. Enter the email code only on Combinado's authorization page.

Read access is required. You can decline write access on the consent screen. The browser must run on the same computer as Gemini CLI so it can return to the local OAuth callback.

Try:

- “What appointments do I have this week?”
- “Prepare a draft quote for Maria for three cleaning visits.”
- “Who still owes me money?”
- “Move Ana's next appointment to tomorrow at 10.”

Rescheduling and recording money already received show a preview and require confirmation. Draft quotes are not sent to clients. Changes appear in Combinado at the next sync. The connector does not send messages, delete records or move money.

## Control and privacy

The extension is enabled on installation. To turn it off:

```bash
gemini extensions disable combinado
```

Re-enable it with `gemini extensions enable combinado`. To remove it, use `gemini extensions uninstall combinado`. Disabling or uninstalling does not revoke an existing server authorization: use **Sign out of all sessions** in Combinado to revoke all connections. This also signs out your other Combinado sessions.

The assistant receives the work records returned by the tools you use. Your conversations are handled by Google under its terms. See the [Combinado privacy policy](https://starthrop.com/en/combinado/privacy/) and [terms](https://starthrop.com/en/combinado/terms/). Never put a sign-in code or token in a conversation.

## Release and validation

This is the initial review candidate. The MCP authentication updates must be published by the Combinado maintainer before end-to-end use. The repository's pull request records the dependency and validation status. A manifest or installer check alone is not proof of a live account connection.

Test a review branch with:

```bash
gemini extensions install https://github.com/starthrop-dynamics/combinado-gemini-extension --ref codex/cc347-05-gemini
```

The CI validates installation, listing, disabling, re-enabling and removal with the real Gemini CLI in a temporary profile. It does not log in, call a model or contact the production MCP. See [Gemini CLI extensions](https://geminicli.com/docs/extensions/reference/) and [OAuth requirements](https://geminicli.com/docs/tools/mcp-server/).

## Support

[support@starthrop.com](mailto:support@starthrop.com) · [Combinado](https://starthrop.com/en/combinado/)

© Starthrop Dynamics
