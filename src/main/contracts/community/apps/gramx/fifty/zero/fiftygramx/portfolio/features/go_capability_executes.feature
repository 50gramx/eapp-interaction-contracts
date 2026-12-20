# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Go to work so I can use Portfolio.

  @EALC27095 @EAIV27082
  Scenario: Go capability executes
    Given the Portfolio eApp is open
    When capability EALC27095 (Go) is invoked
    Then EAIV27082 (Decision) is not empty
