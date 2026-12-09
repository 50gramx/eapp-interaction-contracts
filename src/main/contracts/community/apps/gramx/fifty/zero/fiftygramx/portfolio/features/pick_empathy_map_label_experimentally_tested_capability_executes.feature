# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Experimentally tested to work so I can use Portfolio.

  @EALC27312 @EAIV27280
  Scenario: Pick Empathy map label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27312 (Pick Empathy map label Experimentally tested) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
