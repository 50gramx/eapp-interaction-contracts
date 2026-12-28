# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open the TOWS wo form to work so I can use Portfolio.

  @EALC76126 @EAIV76261
  Scenario: Open the TOWS wo form capability executes
    Given the Portfolio eApp is open
    When capability EALC76126 (Open the TOWS wo form) is invoked
    Then EAIV76261 (TOWS Strategy Being Changed) is not empty
