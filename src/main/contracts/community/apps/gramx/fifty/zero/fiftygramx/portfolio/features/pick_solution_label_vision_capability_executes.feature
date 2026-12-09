# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Vision to work so I can use Portfolio.

  @EALC27224 @EAIV27202
  Scenario: Pick solution label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27224 (Pick solution label Vision) is invoked
    Then EAIV27202 (Solution Label) is not empty
