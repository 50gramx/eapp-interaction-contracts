# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Agent For Permission to work so I can use Portfolio.

  @EALC73265 @EAIV27573
  Scenario: Pick Agent For Permission capability executes
    Given the Portfolio eApp is open
    When capability EALC73265 (Pick Agent For Permission) is invoked
    Then EAIV27573 (Settings Agent) is not empty
