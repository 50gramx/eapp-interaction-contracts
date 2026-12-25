# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Journey map Part to work so I can use Portfolio.

  @EALC73283 @EAIV27289 @EAIV73260 @EAIV27290 @EAIV27291 @EAIV27292
  Scenario: Change Journey map Part capability executes
    Given the Portfolio eApp is open
    When capability EALC73283 (Change Journey map Part) is invoked
    Then EAIV27289 (Journey map Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27290 (Journey map Words) is not empty
    Then EAIV27291 (Journey map Owner) is not empty
    Then EAIV27292 (Journey map Label) is not empty
