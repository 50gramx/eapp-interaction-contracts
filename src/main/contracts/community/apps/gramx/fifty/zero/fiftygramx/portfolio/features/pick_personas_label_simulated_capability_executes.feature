# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Simulated to work so I can use Portfolio.

  @EALC27292 @EAIV27262
  Scenario: Pick Personas label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27292 (Pick Personas label Simulated) is invoked
    Then EAIV27262 (Personas Label) is not empty
