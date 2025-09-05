# Ash SQL Multiple has_one Relationship Sorting Bug

## Problem Overview

This repository is a sample project to reproduce a bug that occurs in Ash Framework and AshSQL.

**Issue**: Sorting fails when using multiple calculated fields accessed through `has_one` relationships simultaneously.

## Reproducing the Issue

### Working Cases
```elixir
# Sort by single calculated field - SUCCESS
Chat
|> Ash.Query.sort([{calc(expr(last_unread_message.sent_at)), :desc}])
|> Ash.read!()

# Sort by different single calculated field - SUCCESS  
Chat
|> Ash.Query.sort([{calc(expr(last_message.read_at)), :desc}])
|> Ash.read!()
```

### Failing Case
```elixir
# Sort by multiple calculated fields - FAILURE
Chat
|> Ash.Query.sort([
  {calc(expr(last_unread_message.sent_at)), :desc},
  {calc(expr(last_message.read_at)), :desc}
])
|> Ash.read!()
```

## Running Tests

```bash
MIX_ENV=test mix ecto.reset
mix test
```

### Test Results
- ✅ `Sort chat by single calculation - case 1`: SUCCESS
- ✅ `Sort chat by single calculation - case 2`: SUCCESS  
- ❌ `Sort chat by both calculations`: **FAILURE**

### Error Details

The failing test produces the following error:

```
1) test Sort chat by both calculations (MyDomain.ChatTest)
   test/my_domain/chat_test.exs:25
   ** (Ash.Error.Unknown) 
   Bread Crumbs:
     > Exception raised in: MyDomain.Chat.read

   Unknown Error

   * ** (Ecto.Query.CompileError) only one distinct expression is allowed in query
```

The core issue is `(Ecto.Query.CompileError) only one distinct expression is allowed in query`, which indicates that AshSQL is generating SQL with multiple `DISTINCT` clauses when trying to sort by multiple `has_one` relationship fields.

## File Structure

- `lib/my_domain/chat.ex`: Chat resource definition
- `lib/my_domain/message.ex`: Message resource definition
- `test/my_domain/chat_test.exs`: Bug reproduction tests