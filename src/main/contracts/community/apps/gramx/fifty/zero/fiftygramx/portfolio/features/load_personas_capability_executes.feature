# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Personas to work so I can use Portfolio.

  @EALC27281 @EAIV27258 @EAIV27050.uid @EAIV27254
  Scenario: Load Personas capability executes
    Given EAIV27258 (Personas Id) is set to "epn.concierge.v1"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27281 (Load Personas) is invoked
    Then EAIV27254 (Personas Vision) is not empty
