Feature: f

  # before the rule
  @rule
  Rule: one
        about the rule

    @tag
    Scenario: a
      # before the step
      Given b
        | c |

      @examples
      Examples:
        | d |

  # before the second rule
  Rule: two

    Background:
      Given e
      # last
