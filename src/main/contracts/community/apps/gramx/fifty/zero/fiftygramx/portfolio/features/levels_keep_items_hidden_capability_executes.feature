# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Levels: keep items hidden to work so I can use Portfolio.

  @EALC73097 @EAIV27567
  Scenario: Levels: keep items hidden capability executes
    Given the Portfolio eApp is open
    When capability EALC73097 (Levels: keep items hidden) is invoked
    Then EAIV27567 (Settings Levels Mode) is not empty
