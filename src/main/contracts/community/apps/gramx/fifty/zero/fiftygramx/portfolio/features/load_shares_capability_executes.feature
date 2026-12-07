# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Shares to work so I can use Portfolio.

  @EALC27115 @EAIV27117
  Scenario: Load Shares capability executes
    Given the Portfolio eApp is open
    When capability EALC27115 (Load Shares) is invoked
    Then EAIV27117 (Share Answer) is not empty
