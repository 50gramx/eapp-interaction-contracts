# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load PI Board to work so I can use Portfolio.

  @EALC27606 @EAIV76013
  Scenario: Load PI Board capability executes
    Given EAIV76013 (Increment Shown) is set to "test-value"
    When capability EALC27606 (Load PI Board) is invoked
    Then the capability completes without error
