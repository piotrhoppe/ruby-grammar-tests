# Ruby Grammar Test Suite for JRuby Parser

Comprehensive test suite validating grammar coverage across Ruby versions 2.3 through 4.0.

## Overview

This project contains grammar test files for each major Ruby version. Each test file is designed to execute successfully with its corresponding Ruby version.

## Test Files

| Version | File | Ruby Runtime | Status |
|---------|------|--------------|--------|
| 2.3 | `test_ruby23_grammar.rb` | Ruby 2.3.8 | ✅ Passing |
| 2.4 | `test_ruby24_grammar.rb` | Ruby 2.4.10 | ✅ Passing |
| 2.5 | `test_ruby25_grammar.rb` | Ruby 2.5.9 | ✅ Passing |
| 2.6 | `test_ruby26_grammar.rb` | Ruby 2.6.10 | ✅ Passing |
| 2.7 | `test_ruby27_grammar.rb` | Ruby 2.7.8 | ✅ Passing |
| 3.0 | `test_ruby30_grammar.rb` | Ruby 3.0.7 | ✅ Passing |
| 3.1 | `test_ruby31_grammar.rb` | Ruby 3.1.6 | ✅ Passing |
| 3.2 | `test_ruby32_grammar.rb` | Ruby 3.2.9 | ✅ Passing |
| 3.3 | `test_ruby33_grammar.rb` | Ruby 3.3.10 | ✅ Passing |
| 3.4 | `test_ruby34_grammar.rb` | Ruby 3.4.7 | ✅ Passing |
| 4.0 | `test_ruby40_grammar.rb` | Ruby 4.0.2 | ✅ Passing |

## File Structure

Each test file contains comprehensive coverage of grammar constructs for that Ruby version, organized into sections:

- **Basic Literals**: Numbers, strings, symbols, arrays, hashes
- **Operators**: Arithmetic, logical, bitwise, comparison
- **Variables**: Instance, class, global variables
- **Methods**: Definition, parameters, defaults, keyword args, blocks
- **Control Flow**: If/unless, case/when, loops, pattern matching
- **Classes & Modules**: Definition, inheritance, mixins, attr_*
- **Exception Handling**: begin/rescue/ensure, custom exceptions
- **Advanced Features**: Lambdas, procs, yield, method_missing, refinements
- **Version-Specific Additions**: Features introduced in each Ruby release

## Testing

### Quick Test (Single Version)

```bash
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:3.3.10 ruby test_ruby33_grammar.rb
```

### Test All Versions

```bash
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:2.3.8 ruby test_ruby23_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:2.4.10 ruby test_ruby24_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:2.5.9 ruby test_ruby25_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:2.6.10 ruby test_ruby26_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:2.7.8 ruby test_ruby27_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:3.0.7 ruby test_ruby30_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:3.1.6 ruby test_ruby31_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:3.2.9 ruby test_ruby32_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:3.3.10 ruby test_ruby33_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:3.4.7 ruby test_ruby34_grammar.rb
docker run -it --rm -v "$PWD/src":/usr/src/myapp -w /usr/src/myapp ruby:4.0.2 ruby test_ruby40_grammar.rb
```

## Grammar Coverage

### Ruby 2.3 (Baseline)
- Basic operators and control flow
- Classes, modules, and inheritance
- Method definitions with various parameter types
- Exception handling
- String interpolation
- Regular expressions
- Array and Hash operations

### Ruby 2.4 Additions
- Improved keyword arguments
- Hash#transform_values
- Trailing commas in method calls

### Ruby 2.5 Additions
- Hash#transform_keys
- Hash#slice
- Struct with keyword_init

### Ruby 2.6 Additions
- Endless range syntax (1..)
- Numbered block parameters (_1, _2)

### Ruby 2.7 Additions
- Pattern matching (experimental)
- Numbered parameters in blocks
- Keyword argument improvements

### Ruby 3.0 Additions
- Keyword argument enforcement
- Pattern matching (official)
- Numbered parameters stabilized
- Hash#except

### Ruby 3.1 Additions
- Pattern matching enhancements
- Fiber scheduler support
- Pinning operator in patterns

### Ruby 3.2 Additions
- Data class
- Range#step
- Module improvements

### Ruby 3.3 Additions
- Refinements
- Pattern matching completeness

### Ruby 3.4 Additions
- Incremental improvements

### Ruby 4.0 Additions
- Single-line method definitions
- Stricter parameter enforcement
- Pattern matching refinements


## Development Notes

Each test file includes all grammar constructs from its version and previous versions for comprehensive backwards-compatibility testing. This cumulative approach ensures:

1. **Backwards Compatibility**: Features from previous versions continue to work
2. **Version Progression**: Clear evolution of language capabilities
3. **Complete Coverage**: All grammar rules exercised in each version

## References

- [Ruby Programming Language](https://www.ruby-lang.org/)
- [Ruby Syntax Reference](https://ruby-doc.org/)

---

**Test Suite Status**: All 11 versions passing ✅
