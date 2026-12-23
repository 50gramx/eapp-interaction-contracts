# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose ceremony kind Review to work so I can use Portfolio.

  @EALC73072 @EAIV27616
  Scenario: Choose ceremony kind Review capability executes
    Given the Portfolio eApp is open
    When capability EALC73072 (Choose ceremony kind Review) is invoked
    Then EAIV27616 (Ceremony Kind) is not empty
