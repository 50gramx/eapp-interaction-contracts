# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map section Feels to work so I can use Portfolio.

  @EALC27306 @EAIV27277
  Scenario: Pick Empathy map section Feels capability executes
    Given the Portfolio eApp is open
    When capability EALC27306 (Pick Empathy map section Feels) is invoked
    Then EAIV27277 (Empathy map Section Key) is not empty
