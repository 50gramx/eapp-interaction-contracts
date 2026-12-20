# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load roles to work so I can use Portfolio.

  @EALC27551 @EAIV27050.uid @EAIV27531
  Scenario: Load roles capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27551 (Load roles) is invoked
    Then EAIV27531 (Roles List) is not empty
