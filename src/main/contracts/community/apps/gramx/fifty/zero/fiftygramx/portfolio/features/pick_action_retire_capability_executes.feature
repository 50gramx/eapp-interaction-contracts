# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick action retire to work so I can use Portfolio.

  @EALC27167 @EAIV27162
  Scenario: Pick action retire capability executes
    Given the Portfolio eApp is open
    When capability EALC27167 (Pick action retire) is invoked
    Then EAIV27162 (Key Result Action) is not empty
