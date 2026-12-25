# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Empathy map Part to work so I can use Portfolio.

  @EALC73282 @EAIV27277 @EAIV73260 @EAIV27278 @EAIV27279 @EAIV27280
  Scenario: Change Empathy map Part capability executes
    Given the Portfolio eApp is open
    When capability EALC73282 (Change Empathy map Part) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27278 (Empathy map Words) is not empty
    Then EAIV27279 (Empathy map Owner) is not empty
    Then EAIV27280 (Empathy map Label) is not empty
