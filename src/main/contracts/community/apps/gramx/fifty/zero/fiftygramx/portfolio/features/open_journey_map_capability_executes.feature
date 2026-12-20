# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Journey map to work so I can use Portfolio.

  @EALC27318 @EAIV27050.uid @EAIV27283
  Scenario: Open Journey map capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27318 (Open Journey map) is invoked
    Then EAIV27283 (Persona List) is not empty
