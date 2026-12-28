# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change the TOWS notes to work so I can use Portfolio.

  @EALC76122 @EAIV27483
  Scenario: Change the TOWS notes capability executes
    Given the Portfolio eApp is open
    When capability EALC76122 (Change the TOWS notes) is invoked
    Then EAIV27483 (TOWS strategies Section Key) is not empty
