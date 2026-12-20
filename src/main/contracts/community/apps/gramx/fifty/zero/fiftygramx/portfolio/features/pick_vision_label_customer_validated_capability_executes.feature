# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Customer validated to work so I can use Portfolio.

  @EALC27137 @EAIV27141
  Scenario: Pick vision label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27137 (Pick vision label Customer validated) is invoked
    Then EAIV27141 (Vision Label) is not empty
