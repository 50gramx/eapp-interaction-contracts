# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose approval rule 2 of 3 to work so I can use Portfolio.

  @EALC73078 @EAIV27571
  Scenario: Choose approval rule 2 of 3 capability executes
    Given the Portfolio eApp is open
    When capability EALC73078 (Choose approval rule 2 of 3) is invoked
    Then EAIV27571 (Settings Document Rule) is not empty
