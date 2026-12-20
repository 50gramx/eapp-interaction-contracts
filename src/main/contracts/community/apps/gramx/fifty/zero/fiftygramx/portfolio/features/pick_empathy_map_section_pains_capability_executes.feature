# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map section Pains to work so I can use Portfolio.

  @EALC27307 @EAIV27277
  Scenario: Pick Empathy map section Pains capability executes
    Given the Portfolio eApp is open
    When capability EALC27307 (Pick Empathy map section Pains) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
