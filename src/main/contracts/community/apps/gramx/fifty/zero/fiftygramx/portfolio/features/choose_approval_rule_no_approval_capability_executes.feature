# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose approval rule No approval to work so I can use Portfolio.

  @EALC73075 @EAIV27571
  Scenario: Choose approval rule No approval capability executes
    Given the Portfolio eApp is open
    When capability EALC73075 (Choose approval rule No approval) is invoked
    Then EAIV27571 (Settings Document Rule) is not empty
