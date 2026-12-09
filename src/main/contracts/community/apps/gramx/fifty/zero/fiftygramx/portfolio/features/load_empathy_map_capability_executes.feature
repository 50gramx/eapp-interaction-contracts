# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Empathy map to work so I can use Portfolio.

  @EALC27301 @EAIV27276 @EAIV27050.uid @EAIV27272
  Scenario: Load Empathy map capability executes
    Given EAIV27276 (Empathy map Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27301 (Load Empathy map) is invoked
    Then EAIV27272 (Empathy map Vision) is not empty
