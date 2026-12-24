# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load the top bar count to work so I can use Portfolio.

  @EALC28831 @EAIV27050.uid @EAIV27576 @EAIV27529
  Scenario: Load the top bar count capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27576 (Surface Device) is set to "test-value"
    When capability EALC28831 (Load the top bar count) is invoked
    Then EAIV27529 (Home) is not empty
