# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Vision to work so I can use Portfolio.

  @EALC27309 @EAIV27280
  Scenario: Pick Empathy map label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27309 (Pick Empathy map label Vision) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
