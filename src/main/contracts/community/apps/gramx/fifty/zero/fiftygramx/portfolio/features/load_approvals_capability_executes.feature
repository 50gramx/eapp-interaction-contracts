# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load approvals to work so I can use Portfolio.

  @EALC27537 @EAIV27050.uid @EAIV27512
  Scenario: Load approvals capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27537 (Load approvals) is invoked
    Then EAIV27512 (Approvals Answer) is not empty
