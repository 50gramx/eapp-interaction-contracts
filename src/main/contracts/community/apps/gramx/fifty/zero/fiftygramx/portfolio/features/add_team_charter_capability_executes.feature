# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Team charter to work so I can use Portfolio.

  @EALC27448 @EAIV27414 @EAIV27415 @EAIV27050.uid @EAIV27407
  Scenario: Add Team charter capability executes
    Given EAIV27414 (Team charter New Name) is set to "test-value"
    And EAIV27415 (Team charter New Product) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27448 (Add Team charter) is invoked
    Then EAIV27407 (Team charter Saved) is not empty
