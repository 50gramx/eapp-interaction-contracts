# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Item tab cost to work so I can use Portfolio.

  @EALC73293 @EAIV73263
  Scenario: Item tab cost capability executes
    Given the Portfolio eApp is open
    When capability EALC73293 (Item tab cost) is invoked
    Then EAIV73263 (Item Tab) is not empty
