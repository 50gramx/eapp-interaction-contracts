# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load general settings to work so I can use Portfolio.

  @EALC27566 @EAIV27050.uid @EAIV27552
  Scenario: Load general settings capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27566 (Load general settings) is invoked
    Then EAIV27552 (General Answer) is not empty
