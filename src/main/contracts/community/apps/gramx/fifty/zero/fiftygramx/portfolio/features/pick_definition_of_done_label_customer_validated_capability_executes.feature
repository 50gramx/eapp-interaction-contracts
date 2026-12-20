# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done label Customer validated to work so I can use Portfolio.

  @EALC27441 @EAIV27397
  Scenario: Pick Definition of Done label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27441 (Pick Definition of Done label Customer validated) is invoked
    Then EAIV27397 (Definition of Done Label) is not empty
