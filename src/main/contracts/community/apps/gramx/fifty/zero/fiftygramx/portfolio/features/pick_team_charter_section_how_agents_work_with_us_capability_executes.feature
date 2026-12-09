# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Team charter section How agents work with us to work so I can use Portfolio.

  @EALC27452 @EAIV27409
  Scenario: Pick Team charter section How agents work with us capability executes
    Given the Portfolio eApp is open
    When capability EALC27452 (Pick Team charter section How agents work with us) is invoked
    Then EAIV27409 (Team charter Section Key) is not empty
