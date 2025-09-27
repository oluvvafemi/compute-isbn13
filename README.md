# ISBN-13 Check Digit (Ruby)

A Ruby implementation to calculate the ISBN-13 check digit and produce a complete ISBN-13 string.

## Features

- Calculate the ISBN-13 check digit
- Return either the full ISBN-13 string or only the check digit
- Input sanitization supports strings, integers, and formatted ISBNs with dashes
- RSpec tests covering normal and edge cases

## Usage

### Via Ruby

```ruby
require_relative 'lib/isbn13'

ISBN13.compute("978014300723")                       # => "9780143007234"
ISBN13.compute("978014300723", check_digit_only: true) # => 4
```

### Via CLI

```bash
bin/isbn13 978014300723
# => 9780143007234

ruby bin/isbn13 978014300723 --check-digit-only
# => 4
```

## Running Tests

```bash
bundle install
bundle exec rspec
```
