# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick constraint kind fixed to work so I can use Portfolio.

  @EALC27249 @EAIV27213
  Scenario: Pick constraint kind fixed capability executes
    Given the Portfolio eApp is open
    When capability EALC27249 (Pick constraint kind fixed) is invoked
    Then EAIV27213 (Solution Constraint Kind) is not empty
