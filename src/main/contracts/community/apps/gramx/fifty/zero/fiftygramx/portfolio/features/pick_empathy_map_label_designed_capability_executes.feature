# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Empathy map label Designed to work so I can use Portfolio.

  @EALC27310 @EAIV27280
  Scenario: Pick Empathy map label Designed capability executes
    Given the Portfolio eApp is open
    When capability EALC27310 (Pick Empathy map label Designed) is invoked
    Then EAIV27280 (Empathy map Label) is not empty
