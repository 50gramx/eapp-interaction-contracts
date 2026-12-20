# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Decisions to work so I can use Portfolio.

  @EALC27630 @EAIV27605
  Scenario: Load Decisions capability executes
    Given the Portfolio eApp is open
    When capability EALC27630 (Load Decisions) is invoked
    Then EAIV27605 (Decisions Answer) is not empty
