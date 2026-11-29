# ContextDB: verified long-term memory for Claude

ContextDB gives Claude long-term memory that knows where each fact came from, and checks that memory before a consequential step such as a booking, a refund, or an outbound email. Every check returns `act`, `ask`, or `abstain`:

```json
{ "decision_id": "dec_7f2a", "outcome": "ask", "memories": [], "pending_confirmation_ids": ["mem_31c9"] }
```

`ask` means a matching fact exists but still waits for your confirmation, so Claude asks you before acting.

## What it does

- `get_context` loads your saved preferences and active session context at the start of a chat.
- `session_note` keeps pinned working notes during long tasks.
- `remember` and `evolve` save or update facts with their source: user stated, agent inferred, or third party.
- `recall` searches saved memory by keyword, identifier, or date.
- `recall_for_action` checks memory before a consequential step and returns act, ask, or abstain.
- `pending_confirmations`, `confirm`, and `forget` let you review, confirm, or delete saved memory.

It also includes three skills: `contextdb-customer-memory` (save, recall, correct, and forget facts with their source), `contextdb-action-gate` (check memory before bookings, refunds, emails, and record writes), and `contextdb-compaction` (save facts before a session compacts, then verify them afterwards).

## What data this plugin sends

- The facts and session notes you ask Claude to save, entity and attribute names, and memory search queries go to ContextDB Cloud at api.contextdb.ai, stored under the one ContextDB project you approve when you sign in.
- Sign-in is OAuth 2.1. Claude receives a revocable token for that project and never sees a project key.
- `forget` deletes a memory; erasing a whole project is in the ContextDB Console.
- ContextDB only advises: it does not book, pay, or change anything outside its own memory store.
- Privacy policy: https://contextdb.ai/legal#privacy

## Install in Claude Code

```bash
claude plugin marketplace add atomsai/contextdb-mcp-plugin
claude plugin install contextdb@contextdb
```

Then run `/mcp` in a Claude Code session and sign in with your ContextDB account.

## Status and help

ContextDB Cloud is a hosted alpha with no uptime SLA. Docs: https://contextdb.ai/docs. Support: https://contextdb.ai/legal#support. License: Apache-2.0.
