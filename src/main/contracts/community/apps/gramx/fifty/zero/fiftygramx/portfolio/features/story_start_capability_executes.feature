# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Story Start to work so I can use Portfolio.

  @EALC28800 @EAIV27010 @EAIV27050.uid @EAIV28801
  Scenario: Story Start capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28800 (Story Start) is invoked
    Then EAIV28801 (Story Answer) is not empty
