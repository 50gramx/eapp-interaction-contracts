# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change A Persona Section to work so I can use Portfolio.

  @EALC73280 @EAIV27259 @EAIV73260 @EAIV27260 @EAIV27261 @EAIV27262
  Scenario: Change A Persona Section capability executes
    Given the Portfolio eApp is open
    When capability EALC73280 (Change A Persona Section) is invoked
    Then EAIV27259 (Personas Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27260 (Personas Words) is not empty
    Then EAIV27261 (Personas Owner) is not empty
    Then EAIV27262 (Personas Label) is not empty
