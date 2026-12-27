Feature: comments

Scenario Outline: disabled step
      Given a
      # When b
        # deeper
      # Then c

   Examples:
      | x |
      | 1 |
         # | 2 |

Scenario Outline: comment above the next line
      Given a
      When b

         # comment
           # deeper
   Examples:
      | x |

# unchanged

        # unchanged
          # deeper

Scenario: aligned with the step
      Given a
      # And b
   Scenario: aligned with the scenario
      Given a
   # comment
   Scenario: aligned with neither
      Given a
         # comment
   Scenario: last
      Given a
# Then b
