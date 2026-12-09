# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Work In Company to work so I can use Portfolio.

  @EALC27355 @EAIV27062
  Scenario: Work In Company capability executes
    Given the Portfolio eApp is open
    When capability EALC27355 (Work In Company) is invoked
    Then EAIV27062 (Set Up Answer) is not empty
