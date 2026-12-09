# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures label Human tested to work so I can use Portfolio.

  @EALC27384 @EAIV27335
  Scenario: Pick Business figures label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27384 (Pick Business figures label Human tested) is invoked
    Then EAIV27335 (Business figures Label) is not empty
