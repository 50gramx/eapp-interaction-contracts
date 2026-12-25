# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decline a gramx card from its own card to work so I can use Portfolio.

  @EALC73270 @EAIV72022 @EAIV72023
  Scenario: Decline a gramx card from its own card capability executes
    Given the Portfolio eApp is open
    When capability EALC73270 (Decline a gramx card from its own card) is invoked
    Then EAIV72022 (Selected gramx card id) is not empty
    Then EAIV72023 (Selected gramx card title) is not empty
