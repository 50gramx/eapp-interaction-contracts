# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value stream to work so I can use Portfolio.

  @EALC27467 @EAIV27425
  Scenario: Pick Value stream capability executes
    Given the Portfolio eApp is open
    When capability EALC27467 (Pick Value stream) is invoked
    Then EAIV27425 (Value streams Id) is not empty
