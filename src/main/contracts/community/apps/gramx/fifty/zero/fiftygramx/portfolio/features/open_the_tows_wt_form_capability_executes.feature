# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open the TOWS wt form to work so I can use Portfolio.

  @EALC76128 @EAIV76261
  Scenario: Open the TOWS wt form capability executes
    Given the Portfolio eApp is open
    When capability EALC76128 (Open the TOWS wt form) is invoked
    Then EAIV76261 (TOWS Strategy Being Changed) is not empty
