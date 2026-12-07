# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Roll back to work so I can use Portfolio.

  @EALC27108 @EAIV27104
  Scenario: Roll back capability executes
    Given the Portfolio eApp is open
    When capability EALC27108 (Roll back) is invoked
    Then EAIV27104 (Release Decision) is not empty
