# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Spend against business cases to work so I can use Portfolio.

  @EALC28829 @EAIV27050.uid @EAIV28879
  Scenario: Load Home Spend against business cases capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28829 (Load Home Spend against business cases) is invoked
    Then EAIV28879 (Home Spend against business cases Answer) is not empty
