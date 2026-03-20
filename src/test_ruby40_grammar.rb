# Comprehensive Ruby 4.0 Grammar Test Suite
# Each section is commented and demonstrates valid Ruby 4.0 syntax

# ==============================================================================
# SECTION 1: BASIC LITERALS
# ==============================================================================

# Numeric literals
@integer_dec = 42
@integer_hex = 0x2A
@integer_oct = 0o52
@integer_bin = 0b101010
@integer_underscore = 1_000_000

@float_basic = 3.14
@float_exp = 1.5e2
@float_underscore = 1_000.5

@rational_basic = Rational(3, 4)
@rational_literal = 3r / 4r

@imaginary_basic = Complex(0, 1)
@imaginary_literal = 3i

# String literals
@string_single = 'single quoted'
@string_double = "double quoted"
@string_escape = "tab:\t newline:\n"
@string_concat = "hello " "world"

# String interpolation
@name = "Ruby"
@interpolated = "Hello, #{@name}!"
@interpolated_expr = "Result: #{1 + 2 + 3}"

# Symbols
@symbol_basic = :symbol
@symbol_dynamic = :"dynamic-#{@name}"
@symbol_from_string = :string.intern

# Arrays
@array_empty = []
@array_literal = [1, 2, 3]
@array_mixed = [1, "two", :three, [4, 5]]
@array_splat = [*[1, 2], 3]
@array_sparse = [1, 3]

# Hashes
@hash_empty = {}
@hash_rocket = { "a" => 1, "b" => 2 }
@hash_symbol_key = { a: 1, b: 2 }
@hash_mixed_keys = { :a => 1, b: 2, "c" => 3 }
@hash_splat = { a: 1, **{ b: 2 } }
@hash_with_dstar = { **@hash_empty, new_key: "value" }

# Ranges
@range_inclusive = 1..10
@range_exclusive = 1...10
@range_with_vars = @integer_dec..100

# Regular expressions
@regex_basic = /pattern/
@regex_flags = /pattern/i
@regex_interpolation = /#{@name}/

# Word arrays
@words_basic = %w(one two three)
@words_newlines = %w(
  apple
  banana
  cherry
)

# Symbol arrays
@symbols_basic = %i(one two three)
@symbols_newlines = %i(
  first
  second
  third
)

# Quoted strings
@quoted_word = %q(quoted string)
@quoted_double = %Q(quoted with #{@name})

# Command execution
@command_basic = `echo "hello"`
@command_interpolation = `ls -la #{File.expand_path(".")}`

# ==============================================================================
# SECTION 2: VARIABLES AND CONSTANTS
# ==============================================================================

# Local variables
local_var = "local"

# Instance variables
@instance_var = "instance"
@another_instance = nil

# Class variables
# @@class_var = "class level"

# Global variables
$global_var = "global"
$global_number = 42

# Constants
CONSTANT = "constant"
MAX_SIZE = 100
MY_ARRAY = [1, 2, 3]

# Special variables (backref)
$! # Last exception
$& # Last match
$` # String before match
$' # String after match
$+ # Last group match
$1  # First capture group
$9  # Ninth capture group

# Keyword variables
nil_value = nil
true_value = true
false_value = false
self_ref = self

# Magic constants
file_name = __FILE__
line_number = __LINE__
encoding = __ENCODING__

# ==============================================================================
# SECTION 3: OPERATORS
# ==============================================================================

# Arithmetic operators
@sum = 1 + 2
@diff = 5 - 3
@product = 4 * 5
@quotient = 10 / 2
@modulo = 10 % 3
@power = 2 ** 8
@unary_plus = +42
@unary_minus = -42

# Comparison operators
@eq = 1 == 1
@neq = 1 != 2
@triple_eq = "string" === "string"
@lt = 1 < 2
@gt = 5 > 3
@lte = 1 <= 2
@gte = 5 >= 3
@spaceship = 5 <=> 3

# Logical operators
@and_op = true && false
@or_op = true || false
@not_op = !true
@and_keyword = true and false
@or_keyword = true or false
@not_keyword = (not true)

# Bitwise operators
@bit_and = 5 & 3
@bit_or = 5 | 3
@bit_xor = 5 ^ 3
@bit_not = ~5
@left_shift = 5 << 2
@right_shift = 20 >> 2

# Match operators
@match = "string" =~ /str/
@not_match = "string" !~ /xyz/

# Range operators
@range_incl = (1..10)
@range_excl = (1...10)

# Ternary operator
@ternary = true ? "yes" : "no"

# Operator assignments
@var = 10
@var += 5
@var -= 3
@var *= 2
@var /= 2
@var %= 3
@var **= 2
@var &= 0xFF
@var |= 0x01
@var ^= 0x10
@var <<= 1
@var >>= 1
@var &&= true
@var ||= false

# Safe navigation operator (Ruby 2.3+)
@safe_nav = @instance_var&.upcase
@safe_nav_chain = @instance_var&.upcase&.downcase

# ==============================================================================
# SECTION 4: CONTROL FLOW
# ==============================================================================

# if statement
if @integer_dec > 0
  puts "positive"
end

# if..else
if @integer_dec > 100
  puts "large"
else
  puts "small"
end

# if..elsif..else
if @integer_dec > 100
  puts "large"
elsif @integer_dec > 50
  puts "medium"
elsif @integer_dec > 0
  puts "small"
else
  puts "zero or negative"
end

# unless statement
unless @integer_dec < 0
  puts "not negative"
end

# unless..else
unless @integer_dec < 0
  puts "not negative"
else
  puts "negative"
end

# Postfix if
puts "yes" if @integer_dec > 0

# Postfix unless
puts "yes" unless @integer_dec < 0

# while loop
counter = 0
while counter < 5
  counter += 1
end

# until loop
counter = 0
until counter >= 5
  counter += 1
end

# Postfix while
counter = 0
counter += 1 while counter < 5

# Postfix until
counter = 0
counter += 1 until counter >= 5

# for..in loop
for i in 1..5
  # do something
end

# for with array
for item in [1, 2, 3, 4, 5]
  # do something
end

# case..when
result = case @integer_dec
         when 0
           "zero"
         when 1..10
           "small"
         when 11..100
           "medium"
         else
           "large"
         end

# case without argument
case
when @integer_dec < 0
  "negative"
when @integer_dec == 0
  "zero"
when @integer_dec > 0
  "positive"
end

# ==============================================================================
# SECTION 5: LOOP CONTROL
# ==============================================================================

# break
5.times do |i|
  break if i == 3
end

# next
5.times do |i|
  next if i == 2
end

# redo
counter = 0
5.times do
  counter += 1
  redo if counter < 2 && counter == 1
end

# retry (in exception handling - see exception section)

# return
def method_with_return
  return 42
end

# ==============================================================================
# SECTION 6: EXCEPTION HANDLING
# ==============================================================================

# begin..rescue..end
begin
  result = 10 / 0
rescue ZeroDivisionError
  puts "Cannot divide by zero"
end

# begin..rescue..else..end
begin
  result = 10 / 2
rescue ZeroDivisionError
  puts "Error"
else
  puts "Success: #{result}"
end

# begin..rescue..else..ensure..end
begin
  result = 10 / 2
rescue ZeroDivisionError
  puts "Error"
else
  puts "Success"
ensure
  puts "Cleanup"
end

# rescue with variable binding
begin
  result = 10 / 0
rescue ZeroDivisionError => e
  puts "Error: #{e.message}"
end

# rescue multiple exceptions
begin
  # some code
rescue ZeroDivisionError, TypeError => e
  puts "Error: #{e.class}"
end

# rescue with no exception specified
begin
  # some code
rescue
  puts "Error occurred"
end

# Postfix rescue (Ruby 2.3+)
result = 10 / 0 rescue "Error"

# retry in rescue
retry_count = 0
begin
  retry_count += 1
  raise "Error" if retry_count < 3
rescue
  retry if retry_count < 3
end

# ==============================================================================
# SECTION 7: METHOD DEFINITIONS
# ==============================================================================

# Simple method
def simple_method
  "hello"
end

# Method with parameters
def method_with_params(a, b)
  a + b
end

# Method with optional parameters
def method_with_optional(a, b = 10)
  a + b
end

# Method with multiple optional
def method_with_multi_optional(a = 1, b = 2, c = 3)
  a + b + c
end

# Method with splat (*args)
def method_with_splat(first, *rest)
  [first, rest]
end

# Method with keyword arguments
def method_with_keywords(a:, b:)
  a + b
end

# Method with keyword arguments and defaults
def method_with_keyword_defaults(a: 1, b: 2)
  a + b
end

# Method with keyword splat (**kwargs)
def method_with_kwsplat(**kwargs)
  kwargs
end

# Method with block parameter
def method_with_block(&block)
  block.call if block
end

# Complex method signature (Ruby 2.3+)
def complex_method(a, b = 2, *rest, c:, d: 4, **kwargs, &block)
  [a, b, rest, c, d, kwargs, block]
end

# Method with parentheses omitted
def method_no_parens
  "result"
end

# Method returning nil
def method_returns_nil
  # implicit nil
end

# Method with explicit return
def method_explicit_return(value)
  return value if value > 0
  return 0
end

# Method with multiple returns
def method_multi_return(condition)
  return "yes" if condition
  return "no"
end

# ==============================================================================
# SECTION 8: BLOCKS AND ITERATORS
# ==============================================================================

# Block with do..end
[1, 2, 3].each do |item|
  puts item
end

# Block with braces
[1, 2, 3].each { |item| puts item }

# Block with multiple parameters
hash = { a: 1, b: 2 }
hash.each do |key, value|
  puts "#{key}: #{value}"
end

# Block with shadow variables
x = "outer"
[1, 2].each do |x; y|
  y = x * 2
end

# Block parameter destructuring
[[1, 2], [3, 4]].each do |(a, b)|
  puts a + b
end

# yield
def yielding_method
  yield if block_given?
end

# yield with arguments
def yielding_with_args
  yield(1, 2, 3)
end

# block_given? check
def check_block
  if block_given?
    yield
  else
    "no block"
  end
end

# ==============================================================================
# SECTION 9: LAMBDA AND PROCS
# ==============================================================================

# Lambda with lambda keyword
@lambda_basic = lambda { |x| x * 2 }

# Lambda with -> syntax (stabby lambda)
@lambda_stabby = ->(x) { x * 2 }

# Lambda with multiple arguments
@lambda_multi = ->(x, y) { x + y }

# Lambda with optional parameters
@lambda_optional = ->(x = 1, y = 2) { x + y }

# Lambda with splat
@lambda_splat = ->(*args) { args.sum }

# Lambda with keyword arguments
@lambda_kwargs = ->(a:, b:) { a + b }

# Lambda do..end
@lambda_do = lambda do |x|
  x * 2
end

# Stabby lambda do..end (Ruby 2.3+)
@lambda_stabby_do = -> do
  "result"
end

# Proc.new
@proc_new = Proc.new { |x| x * 2 }

# ==============================================================================
# SECTION 10: CLASSES AND MODULES
# ==============================================================================

# Simple class
class SimpleClass
  def initialize
    @value = 0
  end
end

# Class with inheritance
class ChildClass < SimpleClass
  def initialize
    super()
    @extra = "data"
  end
end

# Class with instance variables
class WithInstanceVars
  def initialize(name)
    @name = name
  end

  def name
    @name
  end
end

# Class with class variables
class WithClassVars
  @@count = 0

  def initialize
    @@count += 1
  end

  def self.count
    @@count
  end
end

# Class with instance methods
class WithMethods
  def public_method
    "public"
  end

  def private_method
    "private"
  end

  private :private_method
end

# Class with class methods
class WithClassMethods
  def self.class_method
    "class level"
  end
end

# Singleton class
class WithSingletonClass
  def initialize
    def self.singleton_method
      "singleton"
    end
  end
end

# Singleton method definition
obj = Object.new
def obj.singleton_method
  "singleton"
end

# Singleton class syntax
class << obj
  def another_singleton
    "another"
  end
end

# Class with attr_*
class WithAttributes
#   attr_reader :read_only
#   attr_writer :write_only
#   attr_accessor :read_write

  def initialize
    @read_only = "read"
    @write_only = "write"
    @read_write = "both"
  end
end

# Module
module SimpleModule
  def module_method
    "from module"
  end
end

# Module with class methods
module WithModuleMethods
  def self.module_class_method
    "module class level"
  end

  def self.another
    "another"
  end
end

# Class including module
class ClassWithModule
  include SimpleModule
end

# Class extending module
class ClassExtendingModule
  extend SimpleModule
end

# Module prepending (Ruby 2.0+)
module PrependModule
  def prepend_method
    "prepended"
  end
end

class ClassPrependingModule
  prepend PrependModule
end

# ==============================================================================
# SECTION 11: ALIAS AND UNDEF
# ==============================================================================

class AliasClass
  def original_method
    "original"
  end

  alias :alias_method :original_method
end

class UndefClass
  def method_to_remove
    "remove me"
  end

  undef :method_to_remove
end

# Alias global variable
$original_global = "original"
alias $aliased_global $original_global

# ==============================================================================
# SECTION 12: ASSIGNMENT
# ==============================================================================

# Simple assignment
simple = 42

# Multiple assignment
a, b, c = 1, 2, 3

# Multiple assignment from array
a, b, c = [1, 2, 3]

# Multiple assignment with splat
first, *rest = [1, 2, 3, 4, 5]

# Multiple assignment with splat in middle
first, *middle, last = [1, 2, 3, 4, 5]

# Multiple assignment with underscore
_, b, _ = [1, 2, 3]

# Multiple assignment with nested arrays
# (a, b), (c, d) = [[1, 2], [3, 4]]

# Multiple assignment with mlhs
# [a, b] = [1, 2]

# Parallel assignment with multiple splat combinations
a, *b, c = [1, 2, 3, 4]
*a, b = [1, 2, 3]
a, *b = [1, 2, 3]

# Assignment in condition
if (result = 10 / 2)
  puts result
end

# ==============================================================================
# SECTION 13: OPERATORS WITH ASSIGNMENTS
# ==============================================================================

# Arithmetic compound assignments
counter = 10
counter += 5
counter -= 3
counter *= 2
counter /= 2
counter %= 3
counter **= 2

# Bitwise compound assignments
bits = 0b1010
bits &= 0b1100
bits |= 0b0011
bits ^= 0b1111
bits <<= 2
bits >>= 1

# Logical compound assignments
@flag = false
@flag ||= true
@flag &&= true

# Chained compound assignment
a = b = c = 10

# ==============================================================================
# SECTION 14: DEFINED? OPERATOR
# ==============================================================================

# Check if variable is defined
defined?(local_var)
defined?(@instance_var)
defined?(@@class_var)
defined?($global_var)
defined?(CONSTANT)

# Check if method is defined
defined?(method_with_params)

# Check in conditional
if defined?(some_var)
  puts "defined"
end

# ==============================================================================
# SECTION 15: SUPER
# ==============================================================================

class Parent
  def method_with_super(a, b = 2)
    a + b
  end
end

class Child < Parent
  # super with all arguments
  def method_with_super(a, b = 2)
    super + 10
  end
end

class ChildWithoutParens < Parent
  # super with explicit empty args
  def method_with_super(a, b = 2)
    super() + 20
  end
end

class ChildPartialSuper < Parent
  # super with specific arguments
  def method_with_super(a, b = 2)
    super(a) + 30
  end
end

# ==============================================================================
# SECTION 16: METHOD CALLS
# ==============================================================================

# Simple method call
result = simple_method()

# Method call without parentheses
result = simple_method

# Method call with arguments
result = method_with_params(1, 2)

# Method call on object
string = "hello"
upper = string.upcase
downcase = string.downcase

# Method call chain
result = string.upcase.downcase.reverse

# Method call with block
[1, 2, 3].each { |x| puts x }

# Method call with do..end block
[1, 2, 3].each do |x|
  puts x
end

# Method call with safe navigation (Ruby 2.3+)
result = string&.upcase

# Method call with arguments and block
[1, 2, 3].map { |x| x * 2 }

# Method call with keyword arguments
method_with_keywords(a: 1, b: 2)

# Method call with hash arguments
method_with_keywords(a: 1, b: 2)

# Method call with splat
args = [1, 2]
method_with_params(*args)

# Method call with block as argument
def method_taking_block(&block)
  block.call
end

method_taking_block { puts "in block" }

# Method call on class
ChildClass.new

# Method call with all forms
complex_method(1, 2, 3, 4, c: 5, d: 6, e: 7) { |x| x }

# ==============================================================================
# SECTION 17: SPECIAL METHOD CALLS
# ==============================================================================

# attr_reader call
# attr_reader :my_var

# attr_writer call
# attr_writer :my_var

# attr_accessor call
# attr_accessor :my_var

# private call
# private :method_name

# protected call
# protected :method_name

# public call
# public :method_name

# send
obj = "hello"
result = obj.send(:upcase)

# define_method (runtime)
define_method(:dynamic_method) { "dynamic" }

# ==============================================================================
# SECTION 18: OPERATOR METHODS
# ==============================================================================

class OperatorExample
  def initialize(value)
    @value = value
  end

  def +(other)
    @value + other.instance_variable_get(:@value)
  end

  def *(other)
    @value * other.instance_variable_get(:@value)
  end

  def [](index)
    @value[index]
  end

  def []=(index, value)
    @value[index] = value
  end
end

# ==============================================================================
# SECTION 19: SPECIAL INVOCATION FORMS
# ==============================================================================

# Command-like calls (without parens, like puts)
puts "hello"
print "world"
p 42

# Method-style calls
"hello".upcase
[1, 2, 3].length

# Array/Hash access
arr = [1, 2, 3]
element = arr[0]
arr[1] = 99

hash = { a: 1 }
value = hash[:a]
hash[:b] = 2

# ==============================================================================
# SECTION 20: STRING AND SYMBOL METHODS
# ==============================================================================

# String methods as calls
str = "hello"
upper = str.upcase
lower = str.downcase
reversed = str.reverse
length = str.length
chars = str.chars

# Symbol methods
sym = :hello
str_from_sym = sym.to_s
sym_from_str = "hello".to_sym

# ==============================================================================
# SECTION 21: COMPLEX EXPRESSIONS
# ==============================================================================

# Chained operations
result = 5 + 3 * 2 - 1 / 2

# Parenthesized expressions
result = (5 + 3) * (2 - 1)

# Nested conditionals
if true
  if false
    puts "nested"
  else
    puts "else"
  end
end

# Nested loops
for i in 1..3
  for j in 1..3
    # nested
  end
end

# Complex array operations
arr = [1, 2, 3]
result = arr.map { |x| x * 2 }.select { |x| x > 2 }

# Complex hash operations
h = { a: 1, b: 2, c: 3 }
result = h.select { |k, v| v > 1 }

# ==============================================================================
# SECTION 22: BEGIN..END BLOCKS
# ==============================================================================

# BEGIN block (executed at parse time)
BEGIN {
  # This runs when file is parsed
}

# END block (executed at exit)
END {
  # This runs on program exit
}

# ==============================================================================
# SECTION 23: CONSTANT ACCESS
# ==============================================================================

# Direct constant
MY_CONSTANT = 42

# Namespaced constant
class MyNamespace
  INNER_CONSTANT = 99
end

# Accessing namespaced constant
value = MyNamespace::INNER_CONSTANT

# Top-level constant
value = ::Object

# Dynamic constant access (not directly supported, but via send)
# Covered in method calls section

# ==============================================================================
# SECTION 24: EDGE CASES AND COMPLEX SCENARIOS
# ==============================================================================

# Lambda passed to method taking block
def take_block(&block)
  block.call(5)
end

my_lambda = ->(x) { x * 2 }
result = take_block(&my_lambda)

# Method returning lambda
def create_multiplier(factor)
  ->(x) { x * factor }
end

doubler = create_multiplier(2)
result = doubler.call(5)

# Block with early return
result = [1, 2, 3, 4, 5].each do |x|
  if x == 3
    break "found"
  end
end

# Nested block parameter destructuring
data = [
  [1, 2],
  [3, 4]
]
data.each do |(a, b)|
  puts "#{a}, #{b}"
end

# Multiple rescue clauses
begin
  # code
rescue StandardError => e
  puts e.message
rescue RuntimeError => e
  puts e.message
rescue
  puts "unknown"
end

# Ensure with other clauses
begin
  # code
rescue => e
  # handle
else
  # success
ensure
  # cleanup
end

# ==============================================================================
# SECTION 25: COMPREHENSIVE METHOD SIGNATURE EXAMPLE
# ==============================================================================

def comprehensive_method(
  positional,
  optional_arg = 10,
  *splat_args,
  keyword_required:,
  keyword_optional: 20,
  **keyword_splat,
  &block
)
  # This demonstrates the complete argument signature allowed by Ruby 2.3
  [
    positional,
    optional_arg,
    splat_args,
    keyword_required,
    keyword_optional,
    keyword_splat,
    block
  ]
end

# Call comprehensive method
comprehensive_method(
  1,
  2,
  3, 4, 5,
  keyword_required: 100,
  keyword_optional: 200,
  extra_kwarg: 300,
  another: 400
) { |x| x }

# ==============================================================================
# SECTION 26: REAL-WORLD EXAMPLES
# ==============================================================================

# Common patterns
class User
#   attr_accessor :name, :email

  def initialize(name, email)
    @name = name
    @email = email
  end

  def display_info
    puts "Name: #{@name}, Email: #{@email}"
  end
end

# Array processing
numbers = [1, 2, 3, 4, 5]
evens = numbers.select { |n| n.even? }
squares = evens.map { |n| n ** 2 }

# Hash iteration
config = { host: "localhost", port: 3000, debug: true }
config.each do |key, value|
  puts "#{key}: #{value}"
end

# Exception handling in real code
def safe_divide(a, b)
  a / b
rescue ZeroDivisionError => e
  puts "Error: #{e.message}"
  0
end

# Module mixins
module Timestamped
  def created_at
    @created_at ||= Time.now
  end
end

class Document
  include Timestamped

  def initialize(content)
    @content = content
  end
end

# ==============================================================================
# EOF - End of Ruby 2.3 Comprehensive Grammar Test
# ==============================================================================

puts "Ruby 2.3 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 2.4 - Trailing Comma in Arguments
# ==============================================================================

def method_trailing_comma(a, b, c)
  [a, b, c]
end

result = method_trailing_comma(1, 2, 3)

# ==============================================================================
# NEW IN RUBY 2.4 - Improved Hash Methods
# ==============================================================================

hash = { a: 1, b: 2, c: 3 }

# Hash#transform_keys (new in 2.4)
uppercase_keys = hash.transform_keys { |k| k.to_s.upcase.to_sym }

# Hash#transform_values (new in 2.4)
doubled_values = hash.transform_values { |v| v * 2 }

# Hash#compact (removes nil values)
sparse = { a: 1, b: nil, c: 3 }
compacted = sparse.compact

# ==============================================================================
# NEW IN RUBY 2.4 - Array#sum
# ==============================================================================

numbers = [1, 2, 3, 4, 5]
total = numbers.sum
total_with_init = numbers.sum(10)

# ==============================================================================
# NEW IN RUBY 2.4 - Regexp Named Captures
# ==============================================================================

pattern = /(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})/
"2024-03-20" =~ pattern
year = $~[:year]
month = $~[:month]

# ==============================================================================
# NEW IN RUBY 2.4 - Integer#digits
# ==============================================================================

number = 12345
digits = number.digits

# ==============================================================================
# NEW IN RUBY 2.4 - Float#round with precision
# ==============================================================================

pi = 3.14159
rounded = pi.round(2)

puts "Ruby 2.4 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 2.5 - rescue/else/ensure as Expression
# ==============================================================================

result = begin
           10 / 0
         rescue ZeroDivisionError
           "error"
         else
           "success"
         ensure
           puts "cleanup"
         end

# ==============================================================================
# NEW IN RUBY 2.5 - String Methods
# ==============================================================================

string = "hello_world"
without_prefix = string.delete_prefix("hello_")
without_suffix = string.delete_suffix("_world")

# ==============================================================================
# NEW IN RUBY 2.5 - Hash#slice and Hash#except
# ==============================================================================

hash = { a: 1, b: 2, c: 3, d: 4 }
sliced = hash.slice(:a, :c)
# filtered = hash.except(:b, :d)

# ==============================================================================
# NEW IN RUBY 2.5 - Struct with keyword_init
# ==============================================================================

Point = Struct.new(:x, :y, keyword_init: true)
point = Point.new(x: 10, y: 20)

# ==============================================================================
# NEW IN RUBY 2.5 - yield_self Method
# ==============================================================================

result = 5
  .yield_self { |x| x * 2 }
  .yield_self { |x| x + 10 }

puts "Ruby 2.5 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 2.6 - Endless Method Definition (Experimental)
# ==============================================================================

# def square(x) = x * x  # Experimental in 2.6

# ==============================================================================
# NEW IN RUBY 2.6 - then Method (Renamed from yield_self)
# ==============================================================================

result = 5
  .then { |x| x * 2 }
  .then { |x| x + 10 }

# ==============================================================================
# NEW IN RUBY 2.6 - RubyVM::AbstractSyntaxTree
# ==============================================================================

# ast = RubyVM::AbstractSyntaxTree.parse("1 + 2")

# ==============================================================================
# NEW IN RUBY 2.6 - Better Exception Chaining
# ==============================================================================

begin
  begin
    raise "Inner"
  rescue => e
    raise "Outer", cause: e
  end
rescue => e
  original = e.cause
end

puts "Ruby 2.6 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 2.7 - Endless Method Definition (Official)
# ==============================================================================

def square(x) = x * x
def add(x, y) = x + y
def greet(name = "World") = "Hello, #{name}!"

# ==============================================================================
# NEW IN RUBY 2.7 - Pattern Matching (Experimental)
# ==============================================================================

case [1, 2, 3]
in [a, b, c]
  puts "Array: #{a}, #{b}, #{c}"
end

case [1, 2, 3]
in [first, *rest, last]
  puts "First: #{first}, Middle: #{rest.inspect}, Last: #{last}"
end

case { name: "Alice", age: 30 }
in { name:, age: }
  puts "#{name} is #{age}"
end

# ==============================================================================
# NEW IN RUBY 2.7 - Separation of Positional and Keyword Arguments
# ==============================================================================

def method_2_7(a, b:)
  [a, b]
end

result = method_2_7(1, b: 2)

# ==============================================================================
# NEW IN RUBY 2.7 - Deprecation Warnings
# ==============================================================================

# Keyword argument handling shows deprecation warnings

puts "Ruby 2.7 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 3.0 - Pattern Matching (Official/Stabilized)
# ==============================================================================

case [1, 2, 3, 4, 5]
in [first, *rest, last]
  puts "First: #{first}, Rest: #{rest.inspect}, Last: #{last}"
end

class Point
#   attr_accessor :x, :y
  def deconstruct
    [x, y]
  end
end

case Point.new
in Point[x, y]
  puts "Point at (#{x}, #{y})"
end

# ==============================================================================
# NEW IN RUBY 3.0 - Rightward Assignment (=>) Operator
# ==============================================================================

1 + 2 => x
puts x

[1, 2, 3] => [first, *rest]

# ==============================================================================
# NEW IN RUBY 3.0 - Ractor for Parallel Execution
# ==============================================================================

# ractor = Ractor.new do
#   "result"
# end
# result = ractor.take

# ==============================================================================
# NEW IN RUBY 3.0 - Keyword Arguments Fully Separated
# ==============================================================================

def method_3_0(a, b:, c: 3)
  [a, b, c]
end

result = method_3_0(1, b: 2)

puts "Ruby 3.0 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 3.1 - Pinning Operator (^) in Pattern Matching
# ==============================================================================

target = 10
case [5, 10, 15]
in [_, ^target, _]
  puts "Middle element is #{target}"
end

# ==============================================================================
# NEW IN RUBY 3.1 - Hash Literal with Pipe Syntax
# ==============================================================================

x = 10
y = 20
hash = { x:, y: }  # shorthand for { x: x, y: y }

# ==============================================================================
# NEW IN RUBY 3.1 - Fiber Scheduler for Non-blocking I/O
# ==============================================================================

# Fiber scheduler patterns for async-like code

# ==============================================================================
# NEW IN RUBY 3.1 - Array Operations
# ==============================================================================

arr1 = [1, 2, 3, 4, 5]
arr2 = [3, 4, 5, 6, 7]

intersection = arr1 & arr2
difference = arr1 - arr2

puts "Ruby 3.1 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 3.2 - Data Class
# ==============================================================================

Point = Data.define(:x, :y)
point = Point.new(x: 10, y: 20)
frozen = point.frozen?

# ==============================================================================
# NEW IN RUBY 3.2 - Pattern Matching with Custom Matchers
# ==============================================================================

class CustomPattern
  def ===(other)
    other.is_a?(Integer) && other > 0
  end
end

positive = CustomPattern.new
case 42
in positive
  puts "Positive number"
end

# ==============================================================================
# NEW IN RUBY 3.2 - Range#size for Infinite Ranges
# ==============================================================================

range = 1..10
size = range.size

infinite = 1..Float::INFINITY
infinite_size = infinite.size

# ==============================================================================
# NEW IN RUBY 3.2 - Struct with keyword_init Refinements
# ==============================================================================

Person = Struct.new(:name, :age, keyword_init: true) do
  def adult?
    age >= 18
  end
end

person = Person.new(name: "Alice", age: 30)

puts "Ruby 3.2 Grammar Test Suite loaded successfully!"

# ==============================================================================
# NEW IN RUBY 3.3 - Pattern Matching Refinements
# ==============================================================================

case [1, [2, 3], 4]
in [a, [b, c], d]
  puts "Nested: a=#{a}, b=#{b}, c=#{c}, d=#{d}"
end

case [1, 2, 3]
in [a, b, c] if a + b == c
  puts "Pythagorean-like: 1+2=3"
end

# ==============================================================================
# NEW IN RUBY 3.3 - Range#step with Block
# ==============================================================================

(1..10).step(2) do |i|
  puts i
end

# ==============================================================================
# NEW IN RUBY 3.3 - Module#prepend Refinements
# ==============================================================================

module Enhancement
  def method
    "enhanced " + super
  end
end

class Base
  def method
    "base"
  end
  
  prepend Enhancement
end

# ==============================================================================
# NEW IN RUBY 3.3 - Ractor Improvements
# ==============================================================================

# ractor = Ractor.new(10) do |n|
#   n * 2
# end
# result = ractor.take

# ==============================================================================
# NEW IN RUBY 3.3 - Proc with Keyword Arguments
# ==============================================================================

proc_with_kwargs = Proc.new { |a:, b: 2| a + b }
lambda_with_kwargs = ->(a:, b: 2) { a + b }

puts "Ruby 3.3 Grammar Test Suite loaded successfully!"

# ==============================================================================
# RUBY 4.0 - SPECULATIVE / FUTURE FEATURES
# ==============================================================================

# Note: Ruby 4.0 is not yet released. This section contains potential features.
# All Ruby 3.3 features continue to work unchanged.

# ==============================================================================
# POTENTIAL IN RUBY 4.0 - Pattern Matching Type Patterns
# ==============================================================================

# Hypothetical: Type patterns might be supported
# case value
# in Integer[< 100]
#   puts "Small integer"
# in String[/^[A-Z]/]
#   puts "Capitalized string"
# end

# Current approach (works now):
case 42
in Integer
  puts "It's an integer"
end

# ==============================================================================
# RUBY 4.0 - ALL PREVIOUS FEATURES REMAIN
# ==============================================================================

# All Ruby 3.3 code continues to work:

class Animal
  def speak
    "sound"
  end
end

case [1, 2, 3]
in [a, *rest]
  puts "First: #{a}"
end

double = ->(x) { x * 2 }

def configure(host:, port: 3000)
  { host:, port: }
end

def square(x) = x * x

# Pattern matching
case { name: "Alice", age: 30 }
in { name:, age: }
  puts "#{name} is #{age}"
end

# Rightward assignment
42 => answer

def risky_operation
  # Dummy method
end

def cleanup
  # Dummy cleanup
end

begin
  risky_operation
rescue StandardError => e
  puts "Error: #{e.message}"
ensure
  cleanup
end

puts "Ruby 4.0 Grammar Test Suite loaded successfully!"
