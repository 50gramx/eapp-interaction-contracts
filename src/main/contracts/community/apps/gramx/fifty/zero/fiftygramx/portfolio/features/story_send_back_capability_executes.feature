# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Story Send Back to work so I can use Portfolio.

  @EALC28802 @EAIV27010 @EAIV27050.uid @EAIV28804 @EAIV28801
  Scenario: Story Send Back capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV28804 (Note Text) is set to "hello from scenario test"
    When capability EALC28802 (Story Send Back) is invoked
    Then EAIV28801 (Story Answer) is not empty
