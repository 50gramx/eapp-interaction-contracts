# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Themes to work so I can use Portfolio.

  @EALC27001 @EAIV27002 @EAIV27052
  Scenario: Load Themes capability executes
    Given the Portfolio eApp is open
    When capability EALC27001 (Load Themes) is invoked
    Then EAIV27002 (Themes) is not empty
    Then EAIV27052 (Needs Setup) is not empty
