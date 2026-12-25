# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Ask What Is Next to work so I can use Portfolio.

  @EALC73276 @EAIV73247
  Scenario: Ask What Is Next capability executes
    Given the Portfolio eApp is open
    When capability EALC73276 (Ask What Is Next) is invoked
    Then EAIV73247 (Evo Ask Words) is not empty
