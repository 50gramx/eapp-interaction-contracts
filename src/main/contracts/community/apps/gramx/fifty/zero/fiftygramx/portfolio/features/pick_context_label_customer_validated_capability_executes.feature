# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context label Customer validated to work so I can use Portfolio.

  @EALC27245 @EAIV27211
  Scenario: Pick context label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27245 (Pick context label Customer validated) is invoked
    Then EAIV27211 (Solution Context Label) is not empty
