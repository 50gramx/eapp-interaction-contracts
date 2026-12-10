# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Story Answer to work so I can use Portfolio.

  @EALC28803 @EAIV27010 @EAIV27050.uid @EAIV28803 @EAIV28801
  Scenario: Story Answer capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV28803 (Answer Text) is set to "hello from scenario test"
    When capability EALC28803 (Story Answer) is invoked
    Then EAIV28801 (Story Answer) is not empty
