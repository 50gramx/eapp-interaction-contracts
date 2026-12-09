# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load home to work so I can use Portfolio.

  @EALC27547 @EAIV27050.uid @EAIV27576 @EAIV27529
  Scenario: Load home capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27576 (Surface Device) is set to "test-value"
    When capability EALC27547 (Load home) is invoked
    Then EAIV27529 (Home) is not empty
