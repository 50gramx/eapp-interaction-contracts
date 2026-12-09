# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures label Simulated to work so I can use Portfolio.

  @EALC27382 @EAIV27335
  Scenario: Pick Business figures label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27382 (Pick Business figures label Simulated) is invoked
    Then EAIV27335 (Business figures Label) is not empty
