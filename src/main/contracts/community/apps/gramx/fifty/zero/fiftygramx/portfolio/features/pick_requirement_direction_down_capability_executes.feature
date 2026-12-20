# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick requirement direction down to work so I can use Portfolio.

  @EALC27258 @EAIV27226
  Scenario: Pick requirement direction down capability executes
    Given the Portfolio eApp is open
    When capability EALC27258 (Pick requirement direction down) is invoked
    Then EAIV27226 (Solution Requirement Direction) is not empty
