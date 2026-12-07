# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want No-go to work so I can use Portfolio.

  @EALC27096 @EAIV27082
  Scenario: No-go capability executes
    Given the Portfolio eApp is open
    When capability EALC27096 (No-go) is invoked
    Then EAIV27082 (Decision) is not empty
