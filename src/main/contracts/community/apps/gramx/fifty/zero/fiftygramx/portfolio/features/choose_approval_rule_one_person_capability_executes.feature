# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose approval rule One person to work so I can use Portfolio.

  @EALC73076 @EAIV27571
  Scenario: Choose approval rule One person capability executes
    Given the Portfolio eApp is open
    When capability EALC73076 (Choose approval rule One person) is invoked
    Then EAIV27571 (Settings Document Rule) is not empty
