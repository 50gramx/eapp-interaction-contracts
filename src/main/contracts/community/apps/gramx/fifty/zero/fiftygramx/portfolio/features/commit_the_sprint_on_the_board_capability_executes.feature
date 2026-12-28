# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Commit The Sprint On The Board to work so I can use Portfolio.

  @EALC76005 @EAIV27517
  Scenario: Commit The Sprint On The Board capability executes
    Given the Portfolio eApp is open
    When capability EALC76005 (Commit The Sprint On The Board) is invoked
    Then EAIV27517 (Selected item kind) is not empty
