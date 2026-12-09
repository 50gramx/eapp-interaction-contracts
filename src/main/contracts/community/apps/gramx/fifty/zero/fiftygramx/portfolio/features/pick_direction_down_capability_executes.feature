# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick direction down to work so I can use Portfolio.

  @EALC27165 @EAIV27160
  Scenario: Pick direction down capability executes
    Given the Portfolio eApp is open
    When capability EALC27165 (Pick direction down) is invoked
    Then EAIV27160 (Key Result Direction) is not empty
