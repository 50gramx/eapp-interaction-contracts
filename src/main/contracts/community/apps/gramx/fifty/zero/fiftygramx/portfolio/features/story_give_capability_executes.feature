# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Story Give to work so I can use Portfolio.

  @EALC28804 @EAIV27010 @EAIV27050.uid @EAIV28805 @EAIV28811
  Scenario: Story Give capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV28805 (Give To Text) is set to "hello from scenario test"
    When capability EALC28804 (Story Give) is invoked
    Then EAIV28811 (Give Answer) is not empty
