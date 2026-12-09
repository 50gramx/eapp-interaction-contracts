# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Empathy map to work so I can use Portfolio.

  @EALC27300 @EAIV27050.uid @EAIV27271
  Scenario: Open Empathy map capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27300 (Open Empathy map) is invoked
    Then EAIV27271 (Persona List) is not empty
