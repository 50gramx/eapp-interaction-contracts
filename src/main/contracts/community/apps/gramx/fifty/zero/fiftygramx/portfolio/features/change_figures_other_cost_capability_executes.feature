# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Figures other_cost to work so I can use Portfolio.

  @EALC76107 @EAIV27332 @EAIV76147
  Scenario: Change Figures other_cost capability executes
    Given the Portfolio eApp is open
    When capability EALC76107 (Change Figures other_cost) is invoked
    Then EAIV27332 (Business figures Section Key) is not empty
    Then EAIV76147 (Figures Section Title) is not empty
