# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Uncommitted Objective to work so I can use Portfolio.

  @EALC27610 @EAIV27592
  Scenario: Add Uncommitted Objective capability executes
    Given the Portfolio eApp is open
    When capability EALC27610 (Add Uncommitted Objective) is invoked
    Then EAIV27592 (Objective Committed) is not empty
