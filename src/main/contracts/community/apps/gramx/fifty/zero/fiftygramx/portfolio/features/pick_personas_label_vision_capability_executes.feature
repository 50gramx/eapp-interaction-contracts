# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Vision to work so I can use Portfolio.

  @EALC27290 @EAIV27262
  Scenario: Pick Personas label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27290 (Pick Personas label Vision) is invoked
    Then EAIV27262 (Personas Label) is not empty
