# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick theme to work so I can use Portfolio.

  @EALC27162 @EAIV27152
  Scenario: Pick theme capability executes
    Given the Portfolio eApp is open
    When capability EALC27162 (Pick theme) is invoked
    Then EAIV27152 (Theme Id) is not empty
