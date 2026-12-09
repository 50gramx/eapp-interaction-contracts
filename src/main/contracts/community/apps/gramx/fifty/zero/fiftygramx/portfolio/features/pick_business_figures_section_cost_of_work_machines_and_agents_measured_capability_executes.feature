# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Business figures section Cost of work (machines and agents, measured) to work so I can use Portfolio.

  @EALC27377 @EAIV27332
  Scenario: Pick Business figures section Cost of work (machines and agents, measured) capability executes
    Given the Portfolio eApp is open
    When capability EALC27377 (Pick Business figures section Cost of work (machines and agents, measured)) is invoked
    Then EAIV27332 (Business figures Section Key) is not empty
