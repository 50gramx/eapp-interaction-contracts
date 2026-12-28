# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Reports For All Increments to work so I can use Portfolio.

  @EALC76012 @EAIV76017
  Scenario: Reports For All Increments capability executes
    Given the Portfolio eApp is open
    When capability EALC76012 (Reports For All Increments) is invoked
    Then EAIV76017 (Reports Increment Words) is not empty
