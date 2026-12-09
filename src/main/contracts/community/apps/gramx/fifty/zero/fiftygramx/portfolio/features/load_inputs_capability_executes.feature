# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Inputs to work so I can use Portfolio.

  @EALC27642 @EAIV27050.uid @EAIV27628
  Scenario: Load Inputs capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27642 (Load Inputs) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
