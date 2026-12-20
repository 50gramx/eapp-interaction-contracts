# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Release no-go to work so I can use Portfolio.

  @EALC27107 @EAIV27104
  Scenario: Release no-go capability executes
    Given the Portfolio eApp is open
    When capability EALC27107 (Release no-go) is invoked
    Then EAIV27104 (Release Decision) is not empty
