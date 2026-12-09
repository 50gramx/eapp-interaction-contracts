# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Experimentally tested to work so I can use Portfolio.

  @EALC27135 @EAIV27141
  Scenario: Pick vision label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27135 (Pick vision label Experimentally tested) is invoked
    Then EAIV27141 (Vision Label) is not empty
