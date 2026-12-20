# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Market to work so I can use Portfolio.

  @EALC27650 @EAIV27050.uid @EAIV27628
  Scenario: Load Market capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27650 (Load Market) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
