# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add Personas to work so I can use Portfolio.

  @EALC27282 @EAIV27264 @EAIV27265 @EAIV27050.uid @EAIV27257
  Scenario: Add Personas capability executes
    Given EAIV27264 (Personas New Name) is set to "epn.concierge.v1"
    And EAIV27265 (Personas New Product) is set to "epn.concierge.v1"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27282 (Add Personas) is invoked
    Then EAIV27257 (Personas Saved) is not empty
