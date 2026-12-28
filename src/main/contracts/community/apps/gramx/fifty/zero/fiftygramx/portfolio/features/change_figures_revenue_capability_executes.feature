# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Figures revenue to work so I can use Portfolio.

  @EALC76106 @EAIV27332 @EAIV76147
  Scenario: Change Figures revenue capability executes
    Given the Portfolio eApp is open
    When capability EALC76106 (Change Figures revenue) is invoked
    Then EAIV27332 (Business figures Section Key) is not empty
    Then EAIV76147 (Figures Section Title) is not empty
