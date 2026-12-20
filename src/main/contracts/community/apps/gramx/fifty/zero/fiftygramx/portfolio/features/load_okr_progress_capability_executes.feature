# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load OKR Progress to work so I can use Portfolio.

  @EALC27905 @EAIV27906
  Scenario: Load OKR Progress capability executes
    Given the Portfolio eApp is open
    When capability EALC27905 (Load OKR Progress) is invoked
    Then EAIV27906 (Living OKR Answer) is not empty
