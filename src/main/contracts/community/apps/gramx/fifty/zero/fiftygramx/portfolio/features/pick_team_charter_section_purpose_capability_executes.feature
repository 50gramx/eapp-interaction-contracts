# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter section Purpose to work so I can use Portfolio.

  @EALC27450 @EAIV27409
  Scenario: Pick Team charter section Purpose capability executes
    Given the Portfolio eApp is open
    When capability EALC27450 (Pick Team charter section Purpose) is invoked
    Then EAIV27409 (Team charter Section Key) is not empty
