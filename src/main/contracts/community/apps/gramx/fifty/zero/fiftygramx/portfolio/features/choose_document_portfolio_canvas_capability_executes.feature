# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose document Portfolio canvas to work so I can use Portfolio.

  @EALC73253 @EAIV27570
  Scenario: Choose document Portfolio canvas capability executes
    Given the Portfolio eApp is open
    When capability EALC73253 (Choose document Portfolio canvas) is invoked
    Then EAIV27570 (Settings Document Kind) is not empty
