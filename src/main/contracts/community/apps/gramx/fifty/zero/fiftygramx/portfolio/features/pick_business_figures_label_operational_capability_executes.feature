# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures label Operational to work so I can use Portfolio.

  @EALC27387 @EAIV27335
  Scenario: Pick Business figures label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27387 (Pick Business figures label Operational) is invoked
    Then EAIV27335 (Business figures Label) is not empty
