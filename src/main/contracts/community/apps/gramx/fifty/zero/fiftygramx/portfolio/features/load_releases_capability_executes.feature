# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Releases to work so I can use Portfolio.

  @EALC27100 @EAIV27092
  Scenario: Load Releases capability executes
    Given the Portfolio eApp is open
    When capability EALC27100 (Load Releases) is invoked
    Then EAIV27092 (Releases Answer) is not empty
