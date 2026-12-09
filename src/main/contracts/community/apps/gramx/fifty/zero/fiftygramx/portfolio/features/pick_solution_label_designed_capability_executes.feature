# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution label Designed to work so I can use Portfolio.

  @EALC27225 @EAIV27202
  Scenario: Pick solution label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27225 (Pick solution label Designed) is invoked
    Then EAIV27202 (Solution Label) is not empty
