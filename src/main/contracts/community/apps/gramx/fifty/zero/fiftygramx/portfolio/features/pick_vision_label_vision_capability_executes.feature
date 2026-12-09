# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Vision to work so I can use Portfolio.

  @EALC27132 @EAIV27141
  Scenario: Pick vision label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27132 (Pick vision label Vision) is invoked
    Then EAIV27141 (Vision Label) is not empty
