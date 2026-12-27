Feature: empty lines

  Background:
    Given a

  Rule: one

    Example: b

    Scenario: directly below
      Given a

    @tag
    # comment of c
    @other
    Scenario Outline: c
      Given <x>

      @first
      Examples:
        | x |
        | 1 |
        # | 2 |

      # comment of the second examples
      Examples:
        | x |
        # in the middle
        | 3 |

    Scenario: d
      Given a
        """
        Scenario: not a scenario
        """

    # comment of e
    Scenario: e
      Given a
      # And b

    Scenario: f
      Given a

    @far

# away

    Scenario: g


    Scenario: h
