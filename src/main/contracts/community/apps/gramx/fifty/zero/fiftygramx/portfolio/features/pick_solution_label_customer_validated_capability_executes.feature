# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Customer validated to work so I can use Portfolio.

  @EALC27229 @EAIV27202
  Scenario: Pick solution label Customer validated capability executes
    Given the Portfolio eApp is open
    When capability EALC27229 (Pick solution label Customer validated) is invoked
    Then EAIV27202 (Solution Label) is not empty
