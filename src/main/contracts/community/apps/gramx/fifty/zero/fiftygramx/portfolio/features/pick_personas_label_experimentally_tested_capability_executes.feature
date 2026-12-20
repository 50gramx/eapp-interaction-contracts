# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Experimentally tested to work so I can use Portfolio.

  @EALC27293 @EAIV27262
  Scenario: Pick Personas label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27293 (Pick Personas label Experimentally tested) is invoked
    Then EAIV27262 (Personas Label) is not empty
