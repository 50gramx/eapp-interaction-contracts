# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick key result to work so I can use Portfolio.

  @EALC27163 @EAIV27154
  Scenario: Pick key result capability executes
    Given the Portfolio eApp is open
    When capability EALC27163 (Pick key result) is invoked
    Then EAIV27154 (Key Result Id) is not empty
