# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map section Thinks to work so I can use Portfolio.

  @EALC27304 @EAIV27277
  Scenario: Pick Empathy map section Thinks capability executes
    Given the Portfolio eApp is open
    When capability EALC27304 (Pick Empathy map section Thinks) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
