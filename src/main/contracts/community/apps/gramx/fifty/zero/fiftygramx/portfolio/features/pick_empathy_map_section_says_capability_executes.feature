# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map section Says to work so I can use Portfolio.

  @EALC27303 @EAIV27277
  Scenario: Pick Empathy map section Says capability executes
    Given the Portfolio eApp is open
    When capability EALC27303 (Pick Empathy map section Says) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
