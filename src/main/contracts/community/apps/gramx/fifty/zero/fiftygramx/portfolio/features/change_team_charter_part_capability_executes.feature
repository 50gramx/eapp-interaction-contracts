# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Team charter Part to work so I can use Portfolio.

  @EALC73287 @EAIV27409 @EAIV73260 @EAIV27410 @EAIV27411 @EAIV27412
  Scenario: Change Team charter Part capability executes
    Given the Portfolio eApp is open
    When capability EALC73287 (Change Team charter Part) is invoked
    Then EAIV27409 (Team charter Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27410 (Team charter Words) is not empty
    Then EAIV27411 (Team charter Owner) is not empty
    Then EAIV27412 (Team charter Label) is not empty
