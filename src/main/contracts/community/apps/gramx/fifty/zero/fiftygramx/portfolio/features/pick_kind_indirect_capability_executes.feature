# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick kind indirect to work so I can use Portfolio.

  @EALC27196 @EAIV27177
  Scenario: Pick kind indirect capability executes
    Given the Portfolio eApp is open
    When capability EALC27196 (Pick kind indirect) is invoked
    Then EAIV27177 (Competitor Kind) is not empty
