# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures label Designed to work so I can use Portfolio.

  @EALC27381 @EAIV27335
  Scenario: Pick Business figures label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27381 (Pick Business figures label Designed) is invoked
    Then EAIV27335 (Business figures Label) is not empty
