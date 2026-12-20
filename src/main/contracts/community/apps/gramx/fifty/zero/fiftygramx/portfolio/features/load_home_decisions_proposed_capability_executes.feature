# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Home Decisions proposed to work so I can use Portfolio.

  @EALC28826 @EAIV27050.uid @EAIV28870
  Scenario: Load Home Decisions proposed capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC28826 (Load Home Decisions proposed) is invoked
    Then EAIV28870 (Home Decisions proposed Answer) is not empty
