# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose approval rule All, in order to work so I can use Portfolio.

  @EALC73079 @EAIV27571
  Scenario: Choose approval rule All, in order capability executes
    Given the Portfolio eApp is open
    When capability EALC73079 (Choose approval rule All, in order) is invoked
    Then EAIV27571 (Settings Document Rule) is not empty
