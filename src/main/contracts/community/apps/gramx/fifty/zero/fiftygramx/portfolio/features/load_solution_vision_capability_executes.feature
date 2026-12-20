# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Solution Vision to work so I can use Portfolio.

  @EALC27214 @EAIV27198 @EAIV27050.uid @EAIV27194
  Scenario: Load Solution Vision capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27214 (Load Solution Vision) is invoked
    Then EAIV27194 (Solution Vision) is not empty
