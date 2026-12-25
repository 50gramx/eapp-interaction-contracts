# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Value streams Part to work so I can use Portfolio.

  @EALC73289 @EAIV27426 @EAIV73260 @EAIV27427 @EAIV27428 @EAIV27429
  Scenario: Change Value streams Part capability executes
    Given the Portfolio eApp is open
    When capability EALC73289 (Change Value streams Part) is invoked
    Then EAIV27426 (Value streams Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27427 (Value streams Words) is not empty
    Then EAIV27428 (Value streams Owner) is not empty
    Then EAIV27429 (Value streams Label) is not empty
