# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Sign Out to work so I can use Portfolio.

  @EALC76400 @EAIV76400
  Scenario: Sign Out capability executes
    Given the Portfolio eApp is open
    When capability EALC76400 (Sign Out) is invoked
    Then EAIV76400 (Sign Out Answer) is not empty
