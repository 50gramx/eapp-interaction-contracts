# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Solution Intent to work so I can use Portfolio.

  @EALC27253 @EAIV27198 @EAIV27050.uid @EAIV27215
  Scenario: Load Solution Intent capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27253 (Load Solution Intent) is invoked
    Then EAIV27215 (Solution Intent) is not empty
