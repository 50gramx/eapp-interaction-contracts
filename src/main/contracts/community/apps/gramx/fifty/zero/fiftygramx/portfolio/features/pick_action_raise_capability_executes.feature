# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick action raise to work so I can use Portfolio.

  @EALC27168 @EAIV27162
  Scenario: Pick action raise capability executes
    Given the Portfolio eApp is open
    When capability EALC27168 (Pick action raise) is invoked
    Then EAIV27162 (Key Result Action) is not empty
