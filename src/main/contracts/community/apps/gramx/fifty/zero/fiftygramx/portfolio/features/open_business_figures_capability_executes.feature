# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Business figures to work so I can use Portfolio.

  @EALC27372 @EAIV27050.uid @EAIV27326
  Scenario: Open Business figures capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27372 (Open Business figures) is invoked
    Then EAIV27326 (Period List) is not empty
