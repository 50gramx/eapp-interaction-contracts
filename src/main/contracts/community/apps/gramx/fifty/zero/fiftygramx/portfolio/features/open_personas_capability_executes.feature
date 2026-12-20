# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Personas to work so I can use Portfolio.

  @EALC27280 @EAIV27050.uid @EAIV27253
  Scenario: Open Personas capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27280 (Open Personas) is invoked
    Then EAIV27253 (Persona List) is not empty
