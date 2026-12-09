# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Human tested to work so I can use Portfolio.

  @EALC27228 @EAIV27202
  Scenario: Pick solution label Human tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27228 (Pick solution label Human tested) is invoked
    Then EAIV27202 (Solution Label) is not empty
