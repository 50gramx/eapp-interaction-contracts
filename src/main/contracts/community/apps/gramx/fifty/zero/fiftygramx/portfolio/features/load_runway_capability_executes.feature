# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Runway to work so I can use Portfolio.

  @EALC27620 @EAIV27597
  Scenario: Load Runway capability executes
    Given the Portfolio eApp is open
    When capability EALC27620 (Load Runway) is invoked
    Then EAIV27597 (Runway Answer) is not empty
