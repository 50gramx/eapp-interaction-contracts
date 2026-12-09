# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Experimentally tested to work so I can use Portfolio.

  @EALC27227 @EAIV27202
  Scenario: Pick solution label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27227 (Pick solution label Experimentally tested) is invoked
    Then EAIV27202 (Solution Label) is not empty
