# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures label Vision to work so I can use Portfolio.

  @EALC27380 @EAIV27335
  Scenario: Pick Business figures label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27380 (Pick Business figures label Vision) is invoked
    Then EAIV27335 (Business figures Label) is not empty
