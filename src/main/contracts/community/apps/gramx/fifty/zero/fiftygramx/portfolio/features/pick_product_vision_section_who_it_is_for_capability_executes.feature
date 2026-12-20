# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision section Who it is for to work so I can use Portfolio.

  @EALC27267 @EAIV27240
  Scenario: Pick Product Vision section Who it is for capability executes
    Given the Portfolio eApp is open
    When capability EALC27267 (Pick Product Vision section Who it is for) is invoked
    Then EAIV27240 (Product Vision Section Key) is not empty
