# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick competitor to work so I can use Portfolio.

  @EALC27194 @EAIV27175
  Scenario: Pick competitor capability executes
    Given the Portfolio eApp is open
    When capability EALC27194 (Pick competitor) is invoked
    Then EAIV27175 (Competitor Id) is not empty
