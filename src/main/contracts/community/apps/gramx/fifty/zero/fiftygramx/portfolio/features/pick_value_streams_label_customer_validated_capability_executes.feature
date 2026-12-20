# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Value streams label Customer validated to work so I can use Portfolio.

  @EALC27476 @EAIV27429
  Scenario: Pick Value streams label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27476 (Pick Value streams label Customer validated) is invoked
    Then EAIV27429 (Value streams Label) is not empty
