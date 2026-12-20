# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision section The problem to work so I can use Portfolio.

  @EALC27266 @EAIV27240
  Scenario: Pick Product Vision section The problem capability executes
    Given the Portfolio eApp is open
    When capability EALC27266 (Pick Product Vision section The problem) is invoked
    Then EAIV27240 (Product Vision Section Key) is not empty
