# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Settings to work so I can use Portfolio.

  @EALC27121 @EAIV76341 @EAIV27126 @EAIV72052
  Scenario: Load Settings capability executes
    Given the Portfolio eApp is open
    When capability EALC27121 (Load Settings) is invoked
    Then EAIV76341 (Settings Company Save Locked) is not empty
    Then EAIV27126 (Settings Answer) is not empty
    Then EAIV72052 (Settings Limit Loaded) is not empty
