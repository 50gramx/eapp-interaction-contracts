# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Roadmap to work so I can use Portfolio.

  @EALC27337 @EAIV27300 @EAIV27050.uid @EAIV27296
  Scenario: Load Roadmap capability executes
    Given EAIV27300 (Roadmap Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27337 (Load Roadmap) is invoked
    Then EAIV27296 (Roadmap Vision) is not empty
