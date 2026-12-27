Feature: test feature

  Scenario Outline: Compact json
    Given I load data:
      """
      <data>
      """

    Examples:
      | data                              |
      | {"key1":"value2","key2":"value2"} |
      | [1,2,3]                           |
