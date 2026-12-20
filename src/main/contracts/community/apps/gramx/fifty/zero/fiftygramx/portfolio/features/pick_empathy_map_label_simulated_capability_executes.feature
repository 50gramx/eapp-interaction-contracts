# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Simulated to work so I can use Portfolio.

  @EALC27311 @EAIV27280
  Scenario: Pick Empathy map label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27311 (Pick Empathy map label Simulated) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
