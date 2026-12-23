# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Levels: move stories up to work so I can use Portfolio.

  @EALC73098 @EAIV27567
  Scenario: Levels: move stories up capability executes
    Given the Portfolio eApp is open
    When capability EALC73098 (Levels: move stories up) is invoked
    Then EAIV27567 (Settings Levels Mode) is not empty
