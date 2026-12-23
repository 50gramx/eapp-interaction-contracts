# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose ceremony kind Retro to work so I can use Portfolio.

  @EALC73073 @EAIV27616
  Scenario: Choose ceremony kind Retro capability executes
    Given the Portfolio eApp is open
    When capability EALC73073 (Choose ceremony kind Retro) is invoked
    Then EAIV27616 (Ceremony Kind) is not empty
