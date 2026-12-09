# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Human tested to work so I can use Portfolio.

  @EALC27136 @EAIV27141
  Scenario: Pick vision label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27136 (Pick vision label Human tested) is invoked
    Then EAIV27141 (Vision Label) is not empty
