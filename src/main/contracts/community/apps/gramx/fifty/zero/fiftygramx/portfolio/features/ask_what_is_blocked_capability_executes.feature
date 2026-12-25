# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask What Is Blocked to work so I can use Portfolio.

  @EALC73277 @EAIV73247
  Scenario: Ask What Is Blocked capability executes
    Given the Portfolio eApp is open
    When capability EALC73277 (Ask What Is Blocked) is invoked
    Then EAIV73247 (Evo Ask Words) is not empty
