# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Customer accepted to work so I can use Portfolio.

  @EALC27296 @EAIV27262
  Scenario: Pick Personas label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27296 (Pick Personas label Customer accepted) is invoked
    Then EAIV27262 (Personas Label) is not empty
