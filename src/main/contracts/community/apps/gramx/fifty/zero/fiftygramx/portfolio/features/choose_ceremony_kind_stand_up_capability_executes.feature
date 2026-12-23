# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose ceremony kind Stand-up to work so I can use Portfolio.

  @EALC73071 @EAIV27616
  Scenario: Choose ceremony kind Stand-up capability executes
    Given the Portfolio eApp is open
    When capability EALC73071 (Choose ceremony kind Stand-up) is invoked
    Then EAIV27616 (Ceremony Kind) is not empty
