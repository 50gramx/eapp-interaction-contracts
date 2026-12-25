# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Lean UX hypothesis Part to work so I can use Portfolio.

  @EALC73284 @EAIV27373 @EAIV73260 @EAIV27374 @EAIV27375 @EAIV27376
  Scenario: Change Lean UX hypothesis Part capability executes
    Given the Portfolio eApp is open
    When capability EALC73284 (Change Lean UX hypothesis Part) is invoked
    Then EAIV27373 (Lean UX hypothesis Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27374 (Lean UX hypothesis Words) is not empty
    Then EAIV27375 (Lean UX hypothesis Owner) is not empty
    Then EAIV27376 (Lean UX hypothesis Label) is not empty
