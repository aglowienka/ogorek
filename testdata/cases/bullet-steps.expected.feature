Feature: bullet points

  Scenario: format bullet points
    Given Some state
    * Another state
    * Yet another state
    When check formatting
    Then all is good
