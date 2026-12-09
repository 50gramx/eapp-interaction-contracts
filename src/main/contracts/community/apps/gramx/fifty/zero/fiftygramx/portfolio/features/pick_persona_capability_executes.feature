# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Persona to work so I can use Portfolio.

  @EALC27320 @EAIV27288
  Scenario: Pick Persona capability executes
    Given the Portfolio eApp is open
    When capability EALC27320 (Pick Persona) is invoked
    Then EAIV27288 (Journey map Id) is not empty
