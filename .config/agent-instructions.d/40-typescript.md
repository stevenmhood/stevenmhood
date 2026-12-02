# Typescript preferences

## Function Parameters

- ALWAYS use object parameters for ALL function declarations, NEVER positional parameters.
- This applies to:
  - Function declarations: `function myFunc({ param1, param2 }: Options)`
  - Arrow functions: `const myFunc = ({ param1, param2 }: Options) => {}`
  - Method definitions: `myMethod({ param1, param2 }: Options): ReturnType`
  - Constructor parameters: `constructor({ option1, option2 }: Config)`

## Other preferences

- Using 'any' to type parameters is unacceptable, except as a last resort.
- Strongly prefer `const` over `let` unless it distorts readability.
- Avoid redundant defaults - pick one location for the default value, not both:
  - Bad: `doThing({ value: input ?? 'default' })` + `function doThing({ value = 'default' })`
  - Good: `doThing({ value: input })` + `function doThing({ value = 'default' })`
- Use destructuring in array callbacks instead of single-letter variables:
  - Good: `users.filter(({ email }) => email.includes('@'))`
  - Bad: `users.filter(u => u.email.includes('@'))`
  - Good: `filters.findIndex(({ match }) => match.user_id)`
  - Bad: `filters.findIndex(f => f.match.user_id)`

## Date preferences

- Use date-fns to do date arithmetic and formatting.
- Use date-fns-tz when dates need timezone support and/or conversion.
