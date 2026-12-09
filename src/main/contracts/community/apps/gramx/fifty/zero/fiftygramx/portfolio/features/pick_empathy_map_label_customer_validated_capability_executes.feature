# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Customer validated to work so I can use Portfolio.

  @EALC27314 @EAIV27280
  Scenario: Pick Empathy map label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27314 (Pick Empathy map label Customer validated) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
