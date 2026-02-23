# frozen_string_literal: true

# Regex Engine
#
# Build a regular expression engine from scratch using Thompson's NFA construction.
# Parse a regex pattern into an NFA, then simulate it to match input strings.
#
# Supported syntax: literal chars, . (any char), * (zero or more), + (one or more),
# ? (zero or one), | (alternation), () (grouping), \ (escape)
#
# Implement in order:
#   1. parse — convert regex string to postfix token list
#   2. build_nfa — Thompson's construction from postfix
#   3. matches? — simulate NFA on input string
#   4. find_match — find first match position and length
#   5. find_all — find all non-overlapping matches
#   6. to_dot — Graphviz DOT format for visualization

class RegexEngine
  # NFA state. Provided for you — do not modify.
  class State
    attr_accessor :char, :out1, :out2, :accept

    def initialize(char: nil, out1: nil, out2: nil, accept: false)
      @char = char    # nil means epsilon transition
      @out1 = out1
      @out2 = out2
      @accept = accept
    end
  end

  # NFA fragment used during construction. Provided for you — do not modify.
  class Fragment
    attr_accessor :start, :accept

    def initialize(start, accept)
      @start = start
      @accept = accept
    end
  end

  attr_reader :start_state

  # Compile a regex pattern into an NFA.
  #
  # @param pattern [String] regex pattern
  # @raise [ArgumentError] if pattern is empty or invalid
  #
  # Example:
  #   engine = RegexEngine.new("ab*c")
  def initialize(pattern)
    raise NotImplementedError, "Implement initialize"
  end

  # Test if the entire string matches the pattern.
  #
  # @param string [String] input to match
  # @return [Boolean]
  #
  # Example:
  #   RegexEngine.new("a.c").matches?("abc")   #=> true
  #   RegexEngine.new("a.c").matches?("ac")    #=> false
  def matches?(string)
    raise NotImplementedError, "Implement matches?"
  end

  # Find the first match in the string. Returns [start_index, matched_string] or nil.
  #
  # @param string [String] input to search
  # @return [Array(Integer, String), nil]
  #
  # Example:
  #   RegexEngine.new("b+").find_match("aabbc")  #=> [2, "bb"]
  def find_match(string)
    raise NotImplementedError, "Implement find_match"
  end

  # Find all non-overlapping matches in the string.
  #
  # @param string [String] input to search
  # @return [Array<String>]
  #
  # Example:
  #   RegexEngine.new("[0-9]+").find_all("abc123def456")  #=> ["123", "456"]
  def find_all(string)
    raise NotImplementedError, "Implement find_all"
  end

  # Return the number of states in the NFA.
  #
  # @return [Integer]
  def state_count
    raise NotImplementedError, "Implement state_count"
  end

  private

  # Convert an infix regex pattern to postfix with explicit concatenation.
  # Insert '.' for concatenation, then use shunting-yard algorithm.
  #
  # @param pattern [String] regex pattern
  # @return [Array<String>] postfix token list
  def to_postfix(pattern)
    raise NotImplementedError, "Implement to_postfix"
  end

  # Build an NFA from postfix tokens using Thompson's construction.
  #
  # @param postfix [Array<String>] postfix token list
  # @return [State] the start state
  def build_nfa(postfix)
    raise NotImplementedError, "Implement build_nfa"
  end

  # Simulate the NFA on a string using the multi-state approach.
  # Returns true if any state in the final set is an accept state.
  #
  # @param start [State] NFA start state
  # @param string [String] input
  # @return [Boolean]
  def simulate(start, string)
    raise NotImplementedError, "Implement simulate"
  end

  # Compute the epsilon closure of a set of states.
  #
  # @param states [Array<State>] initial states
  # @return [Array<State>] all reachable states via epsilon transitions
  def epsilon_closure(states)
    raise NotImplementedError, "Implement epsilon_closure"
  end
end
