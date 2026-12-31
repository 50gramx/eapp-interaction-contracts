# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show SOPs to work so I can use Portfolio.

  @EALC79004 @EAIV79001
  Scenario: Show SOPs capability executes
    Given the Portfolio eApp is open
    When capability EALC79004 (Show SOPs) is invoked
    Then EAIV79001 (How We Work View) is not empty
