# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Customer accepted to work so I can use Portfolio.

  @EALC27315 @EAIV27280
  Scenario: Pick Empathy map label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27315 (Pick Empathy map label Customer accepted) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
