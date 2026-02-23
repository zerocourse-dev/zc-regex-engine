# Regex Engine

A ZeroCourse project for Course 8.2: Theory of Computation.

## What You'll Build

A regular expression engine from scratch using Thompson's NFA construction. Parse regex patterns into an NFA, then simulate it to match input strings. No Ruby `Regexp` — build it yourself.

### Supported Syntax

| Syntax | Meaning |
|--------|---------|
| `a` | Literal character |
| `.` | Any single character |
| `*` | Zero or more |
| `+` | One or more |
| `?` | Zero or one |
| `\|` | Alternation (or) |
| `()` | Grouping |
| `\` | Escape special character |

### Methods

| Method | Description |
|--------|-------------|
| `initialize(pattern)` | Compile regex to NFA |
| `matches?(string)` | Test full string match |
| `find_match(string)` | Find first match [index, text] |
| `find_all(string)` | All non-overlapping matches |
| `state_count` | Number of NFA states |

## Getting Started

1. Install dependencies: `bundle install`
2. Run the tests: `bundle exec rspec`
3. Open `lib/regex_engine.rb` and implement each method.

## Tips

- Start with `to_postfix`: insert explicit concatenation operators, then use shunting-yard.
- `build_nfa`: use Thompson's construction — each operator creates a small fragment.
- `simulate`: use the multi-state (set-of-states) approach with epsilon closure.
- `matches?` wraps simulate. `find_match` tries each start position.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "star"        # Run only specific tests
```
