# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick outcome won to work so I can use Portfolio.

  @EALC27201 @EAIV27184
  Scenario: Pick outcome won capability executes
    Given the Portfolio eApp is open
    When capability EALC27201 (Pick outcome won) is invoked
    Then EAIV27184 (Competitor Outcome) is not empty
