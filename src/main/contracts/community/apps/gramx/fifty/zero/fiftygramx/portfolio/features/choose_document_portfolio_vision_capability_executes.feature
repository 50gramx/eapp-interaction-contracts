# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Choose document Portfolio vision to work so I can use Portfolio.

  @EALC73252 @EAIV27570
  Scenario: Choose document Portfolio vision capability executes
    Given the Portfolio eApp is open
    When capability EALC73252 (Choose document Portfolio vision) is invoked
    Then EAIV27570 (Settings Document Kind) is not empty
