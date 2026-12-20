# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done label Designed to work so I can use Portfolio.

  @EALC27437 @EAIV27397
  Scenario: Pick Definition of Done label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27437 (Pick Definition of Done label Designed) is invoked
    Then EAIV27397 (Definition of Done Label) is not empty
