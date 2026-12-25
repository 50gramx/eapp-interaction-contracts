# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change Definition of Done Part to work so I can use Portfolio.

  @EALC73286 @EAIV27394 @EAIV73260 @EAIV27395 @EAIV27396 @EAIV27397
  Scenario: Change Definition of Done Part capability executes
    Given the Portfolio eApp is open
    When capability EALC73286 (Change Definition of Done Part) is invoked
    Then EAIV27394 (Definition of Done Section Key) is not empty
    Then EAIV73260 (Persona Section Being Changed) is not empty
    Then EAIV27395 (Definition of Done Words) is not empty
    Then EAIV27396 (Definition of Done Owner) is not empty
    Then EAIV27397 (Definition of Done Label) is not empty
