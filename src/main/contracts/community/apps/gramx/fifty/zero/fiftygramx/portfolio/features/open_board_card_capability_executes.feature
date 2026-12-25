# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Board Card to work so I can use Portfolio.

  @EALC28931 @EAIV73263
  Scenario: Open Board Card capability executes
    Given the Portfolio eApp is open
    When capability EALC28931 (Open Board Card) is invoked
    Then EAIV73263 (Item Tab) is not empty
