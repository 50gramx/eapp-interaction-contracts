# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Human tested to work so I can use Portfolio.

  @EALC27294 @EAIV27262
  Scenario: Pick Personas label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27294 (Pick Personas label Human tested) is invoked
    Then EAIV27262 (Personas Label) is not empty
