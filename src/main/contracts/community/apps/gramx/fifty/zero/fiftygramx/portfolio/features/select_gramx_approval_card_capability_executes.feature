# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Select gramx approval card to work so I can use Portfolio.

  @EALC73010 @EAIV72022 @EAIV72023
  Scenario: Select gramx approval card capability executes
    Given the Portfolio eApp is open
    When capability EALC73010 (Select gramx approval card) is invoked
    Then EAIV72022 (Selected gramx card id) is not empty
    Then EAIV72023 (Selected gramx card title) is not empty
