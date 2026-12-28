# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Commit The Sprint On Its Card to work so I can use Portfolio.

  @EALC76002 @EAIV27516 @EAIV27517
  Scenario: Commit The Sprint On Its Card capability executes
    Given the Portfolio eApp is open
    When capability EALC76002 (Commit The Sprint On Its Card) is invoked
    Then EAIV27516 (Selected item id) is not empty
    Then EAIV27517 (Selected item kind) is not empty
