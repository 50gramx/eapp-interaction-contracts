# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load work stages to work so I can use Portfolio.

  @EALC76342 @EAIV27050.uid @EAIV76351
  Scenario: Load work stages capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC76342 (Load work stages) is invoked
    Then EAIV76351 (Stages Answer) is not empty
