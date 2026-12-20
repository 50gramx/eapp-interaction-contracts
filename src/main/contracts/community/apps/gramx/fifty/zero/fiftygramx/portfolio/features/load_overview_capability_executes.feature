# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Overview to work so I can use Portfolio.

  @EALC27660 @EAIV27050.uid @EAIV27628
  Scenario: Load Overview capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27660 (Load Overview) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
