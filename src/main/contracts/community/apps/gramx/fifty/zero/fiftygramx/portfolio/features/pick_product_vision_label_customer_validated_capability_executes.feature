# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Product Vision label Customer validated to work so I can use Portfolio.

  @EALC27275 @EAIV27243
  Scenario: Pick Product Vision label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27275 (Pick Product Vision label Customer validated) is invoked
    Then EAIV27243 (Product Vision Label) is not empty
