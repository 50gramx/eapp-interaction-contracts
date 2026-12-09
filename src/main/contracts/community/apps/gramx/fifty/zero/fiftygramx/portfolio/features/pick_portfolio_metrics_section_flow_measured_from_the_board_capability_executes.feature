# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio metrics section Flow (measured from the board) to work so I can use Portfolio.

  @EALC27500 @EAIV27468
  Scenario: Pick Portfolio metrics section Flow (measured from the board) capability executes
    Given the Portfolio eApp is open
    When capability EALC27500 (Pick Portfolio metrics section Flow (measured from the board)) is invoked
    Then EAIV27468 (Portfolio metrics Section Key) is not empty
