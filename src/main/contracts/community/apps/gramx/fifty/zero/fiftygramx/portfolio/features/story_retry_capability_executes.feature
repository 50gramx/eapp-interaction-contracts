# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Story Retry to work so I can use Portfolio.

  @EALC28801 @EAIV27010 @EAIV27050.uid @EAIV28801
  Scenario: Story Retry capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28801 (Story Retry) is invoked
    Then EAIV28801 (Story Answer) is not empty
