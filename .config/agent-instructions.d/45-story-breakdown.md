# Story Breakdown

- Break down stories so that automated end-to-end testing is possible from the very first story and all the way through. Don't build pure functions (parsers, mappers) in isolation across multiple stories without an API surface or orchestration layer to test them through. Each story should leave the system in a state where you can hit an endpoint, feed it real data, and verify the result.
