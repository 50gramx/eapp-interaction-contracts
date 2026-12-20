# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done label Simulated to work so I can use Portfolio.

  @EALC27438 @EAIV27397
  Scenario: Pick Definition of Done label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27438 (Pick Definition of Done label Simulated) is invoked
    Then EAIV27397 (Definition of Done Label) is not empty
