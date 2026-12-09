# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map section Gains to work so I can use Portfolio.

  @EALC27308 @EAIV27277
  Scenario: Pick Empathy map section Gains capability executes
    Given the Portfolio eApp is open
    When capability EALC27308 (Pick Empathy map section Gains) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
