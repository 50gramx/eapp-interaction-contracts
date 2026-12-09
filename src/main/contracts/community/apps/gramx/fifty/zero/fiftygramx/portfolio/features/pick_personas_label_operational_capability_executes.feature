# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Personas label Operational to work so I can use Portfolio.

  @EALC27297 @EAIV27262
  Scenario: Pick Personas label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27297 (Pick Personas label Operational) is invoked
    Then EAIV27262 (Personas Label) is not empty
