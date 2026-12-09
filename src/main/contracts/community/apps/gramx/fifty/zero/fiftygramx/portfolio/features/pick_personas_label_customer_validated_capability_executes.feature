# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Customer validated to work so I can use Portfolio.

  @EALC27295 @EAIV27262
  Scenario: Pick Personas label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27295 (Pick Personas label Customer validated) is invoked
    Then EAIV27262 (Personas Label) is not empty
