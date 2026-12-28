# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load The Increments to work so I can use Portfolio.

  @EALC76010 @EAIV76011
  Scenario: Load The Increments capability executes
    Given the Portfolio eApp is open
    When capability EALC76010 (Load The Increments) is invoked
    Then EAIV76011 (PI List Answer) is not empty
