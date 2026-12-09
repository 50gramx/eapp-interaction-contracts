# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Committed Objective to work so I can use Portfolio.

  @EALC27609 @EAIV27592
  Scenario: Add Committed Objective capability executes
    Given the Portfolio eApp is open
    When capability EALC27609 (Add Committed Objective) is invoked
    Then EAIV27592 (Objective Committed) is not empty
