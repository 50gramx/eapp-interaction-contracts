# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show Under way to work so I can use Portfolio.

  @EALC79005 @EAIV79001
  Scenario: Show Under way capability executes
    Given the Portfolio eApp is open
    When capability EALC79005 (Show Under way) is invoked
    Then EAIV79001 (How We Work View) is not empty
