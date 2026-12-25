# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose document Strategic themes to work so I can use Portfolio.

  @EALC73254 @EAIV27570
  Scenario: Choose document Strategic themes capability executes
    Given the Portfolio eApp is open
    When capability EALC73254 (Choose document Strategic themes) is invoked
    Then EAIV27570 (Settings Document Kind) is not empty
