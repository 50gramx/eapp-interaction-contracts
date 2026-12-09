# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Operational to work so I can use Portfolio.

  @EALC27231 @EAIV27202
  Scenario: Pick solution label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27231 (Pick solution label Operational) is invoked
    Then EAIV27202 (Solution Label) is not empty
