# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Release go to work so I can use Portfolio.

  @EALC27106 @EAIV27104
  Scenario: Release go capability executes
    Given the Portfolio eApp is open
    When capability EALC27106 (Release go) is invoked
    Then EAIV27104 (Release Decision) is not empty
