# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Research changed to work so I can use Portfolio.

  @EALC76119 @EAIV27313 @EAIV76217
  Scenario: Change Research changed capability executes
    Given the Portfolio eApp is open
    When capability EALC76119 (Change Research changed) is invoked
    Then EAIV27313 (Research log Section Key) is not empty
    Then EAIV76217 (Research Section Title) is not empty
