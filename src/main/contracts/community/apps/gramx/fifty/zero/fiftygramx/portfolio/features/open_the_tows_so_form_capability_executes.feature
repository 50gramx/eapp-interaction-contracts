# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open the TOWS so form to work so I can use Portfolio.

  @EALC76125 @EAIV76261
  Scenario: Open the TOWS so form capability executes
    Given the Portfolio eApp is open
    When capability EALC76125 (Open the TOWS so form) is invoked
    Then EAIV76261 (TOWS Strategy Being Changed) is not empty
