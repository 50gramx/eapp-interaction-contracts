# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log label Customer validated to work so I can use Portfolio.

  @EALC27367 @EAIV27316
  Scenario: Pick Research log label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27367 (Pick Research log label Customer validated) is invoked
    Then EAIV27316 (Research log Label) is not empty
