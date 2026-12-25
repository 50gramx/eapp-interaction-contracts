# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Item tab history to work so I can use Portfolio.

  @EALC73294 @EAIV73263
  Scenario: Item tab history capability executes
    Given the Portfolio eApp is open
    When capability EALC73294 (Item tab history) is invoked
    Then EAIV73263 (Item Tab) is not empty
