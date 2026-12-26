# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Hand Over to work so I can use Portfolio.

  @EALC73307 @EAIV73273 @EAIV73274
  Scenario: Open Hand Over capability executes
    Given the Portfolio eApp is open
    When capability EALC73307 (Open Hand Over) is invoked
    Then EAIV73273 (Leaver) is not empty
    Then EAIV73274 (Leaver Name) is not empty
