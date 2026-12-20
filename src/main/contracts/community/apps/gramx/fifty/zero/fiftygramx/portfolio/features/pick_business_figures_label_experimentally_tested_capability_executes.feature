# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures label Experimentally tested to work so I can use Portfolio.

  @EALC27383 @EAIV27335
  Scenario: Pick Business figures label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27383 (Pick Business figures label Experimentally tested) is invoked
    Then EAIV27335 (Business figures Label) is not empty
