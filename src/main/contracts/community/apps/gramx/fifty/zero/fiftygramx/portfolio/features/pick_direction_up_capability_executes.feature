# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick direction up to work so I can use Portfolio.

  @EALC27164 @EAIV27160
  Scenario: Pick direction up capability executes
    Given the Portfolio eApp is open
    When capability EALC27164 (Pick direction up) is invoked
    Then EAIV27160 (Key Result Direction) is not empty
