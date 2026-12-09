# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load my roles to work so I can use Portfolio.

  @EALC27552 @EAIV27050.uid @EAIV27532
  Scenario: Load my roles capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27552 (Load my roles) is invoked
    Then EAIV27532 (My Roles) is not empty
