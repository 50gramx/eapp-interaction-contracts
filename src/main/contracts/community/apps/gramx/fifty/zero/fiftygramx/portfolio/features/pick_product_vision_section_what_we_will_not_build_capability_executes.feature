# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision section What we will not build to work so I can use Portfolio.

  @EALC27269 @EAIV27240
  Scenario: Pick Product Vision section What we will not build capability executes
    Given the Portfolio eApp is open
    When capability EALC27269 (Pick Product Vision section What we will not build) is invoked
    Then EAIV27240 (Product Vision Section Key) is not empty
