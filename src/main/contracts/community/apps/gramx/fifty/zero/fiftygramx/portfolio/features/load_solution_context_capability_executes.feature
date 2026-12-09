# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Solution Context to work so I can use Portfolio.

  @EALC27234 @EAIV27198 @EAIV27050.uid @EAIV27204
  Scenario: Load Solution Context capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27234 (Load Solution Context) is invoked
    Then EAIV27204 (Solution Context) is not empty
