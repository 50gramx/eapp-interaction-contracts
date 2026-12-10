# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Agents working now to work so I can use Portfolio.

  @EALC28821 @EAIV27050.uid @EAIV28855
  Scenario: Load Home Agents working now capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28821 (Load Home Agents working now) is invoked
    Then EAIV28855 (Home Agents working now Answer) is not empty
