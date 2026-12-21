# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Commit Sprint to work so I can use Portfolio.

  @EALC27040 @EAIV27010 @EAIV28943 @EAIV27043 @EAIV27011
  Scenario: Commit Sprint capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27040 (Commit Sprint) is invoked
    Then EAIV28943 (Commit Capacity Before) is not empty
    Then EAIV27043 (Sprint Answer) is not empty
    Then EAIV27011 (Current Status) is not empty
