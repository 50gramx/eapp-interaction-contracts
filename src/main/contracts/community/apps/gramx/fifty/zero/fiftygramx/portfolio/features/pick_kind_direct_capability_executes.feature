# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick kind direct to work so I can use Portfolio.

  @EALC27195 @EAIV27177
  Scenario: Pick kind direct capability executes
    Given the Portfolio eApp is open
    When capability EALC27195 (Pick kind direct) is invoked
    Then EAIV27177 (Competitor Kind) is not empty
