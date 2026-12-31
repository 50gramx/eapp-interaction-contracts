# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load general settings to work so I can use Portfolio.

  @EALC73051 @EAIV27050.uid @EAIV76340 @EAIV72049 @EAIV72051
  Scenario: Load general settings capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC73051 (Load general settings) is invoked
    Then EAIV76340 (Settings General Save Locked) is not empty
    Then EAIV72049 (Settings General Answer) is not empty
    Then EAIV72051 (Settings General Loaded) is not empty
