# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Item tab activity to work so I can use Portfolio.

  @EALC73291 @EAIV73263
  Scenario: Item tab activity capability executes
    Given the Portfolio eApp is open
    When capability EALC73291 (Item tab activity) is invoked
    Then EAIV73263 (Item Tab) is not empty
