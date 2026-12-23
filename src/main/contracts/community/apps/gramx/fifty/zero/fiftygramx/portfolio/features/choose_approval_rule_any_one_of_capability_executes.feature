# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose approval rule Any one of to work so I can use Portfolio.

  @EALC73077 @EAIV27571
  Scenario: Choose approval rule Any one of capability executes
    Given the Portfolio eApp is open
    When capability EALC73077 (Choose approval rule Any one of) is invoked
    Then EAIV27571 (Settings Document Rule) is not empty
