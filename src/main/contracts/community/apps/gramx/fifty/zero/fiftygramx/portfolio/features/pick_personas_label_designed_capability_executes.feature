# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Designed to work so I can use Portfolio.

  @EALC27291 @EAIV27262
  Scenario: Pick Personas label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27291 (Pick Personas label Designed) is invoked
    Then EAIV27262 (Personas Label) is not empty
