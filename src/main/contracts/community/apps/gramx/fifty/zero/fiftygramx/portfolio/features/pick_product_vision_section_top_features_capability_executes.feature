# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision section Top features to work so I can use Portfolio.

  @EALC27268 @EAIV27240
  Scenario: Pick Product Vision section Top features capability executes
    Given the Portfolio eApp is open
    When capability EALC27268 (Pick Product Vision section Top features) is invoked
    Then EAIV27240 (Product Vision Section Key) is not empty
