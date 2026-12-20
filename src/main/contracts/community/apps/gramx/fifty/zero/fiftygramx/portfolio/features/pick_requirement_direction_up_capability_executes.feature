# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick requirement direction up to work so I can use Portfolio.

  @EALC27257 @EAIV27226
  Scenario: Pick requirement direction up capability executes
    Given the Portfolio eApp is open
    When capability EALC27257 (Pick requirement direction up) is invoked
    Then EAIV27226 (Solution Requirement Direction) is not empty
