# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load What Changed to work so I can use Portfolio.

  @EALC27900 @EAIV27904 @EAIV27050.uid @EAIV27900 @EAIV27903
  Scenario: Load What Changed capability executes
    Given EAIV27904 (Living Artifact) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27900 (Load What Changed) is invoked
    Then EAIV27900 (Living Changes Since) is not empty
    Then EAIV27903 (Living History) is not empty
