# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Human tested to work so I can use Portfolio.

  @EALC27313 @EAIV27280
  Scenario: Pick Empathy map label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27313 (Pick Empathy map label Human tested) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
