# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Period to work so I can use Portfolio.

  @EALC27375 @EAIV27331
  Scenario: Pick Period capability executes
    Given the Portfolio eApp is open
    When capability EALC27375 (Pick Period) is invoked
    Then EAIV27331 (Business figures Id) is not empty
