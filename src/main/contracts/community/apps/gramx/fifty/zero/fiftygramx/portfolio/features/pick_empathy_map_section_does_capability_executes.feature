# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map section Does to work so I can use Portfolio.

  @EALC27305 @EAIV27277
  Scenario: Pick Empathy map section Does capability executes
    Given the Portfolio eApp is open
    When capability EALC27305 (Pick Empathy map section Does) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
