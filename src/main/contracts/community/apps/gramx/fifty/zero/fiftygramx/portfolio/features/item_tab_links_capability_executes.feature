# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Item tab links to work so I can use Portfolio.

  @EALC73292 @EAIV73263
  Scenario: Item tab links capability executes
    Given the Portfolio eApp is open
    When capability EALC73292 (Item tab links) is invoked
    Then EAIV73263 (Item Tab) is not empty
