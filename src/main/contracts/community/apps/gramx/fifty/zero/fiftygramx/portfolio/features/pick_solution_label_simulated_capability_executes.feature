# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Simulated to work so I can use Portfolio.

  @EALC27226 @EAIV27202
  Scenario: Pick solution label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27226 (Pick solution label Simulated) is invoked
    Then EAIV27202 (Solution Label) is not empty
