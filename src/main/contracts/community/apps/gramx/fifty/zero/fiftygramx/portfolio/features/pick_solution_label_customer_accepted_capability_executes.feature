# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Customer accepted to work so I can use Portfolio.

  @EALC27230 @EAIV27202
  Scenario: Pick solution label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27230 (Pick solution label Customer accepted) is invoked
    Then EAIV27202 (Solution Label) is not empty
