# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Portfolio metrics to work so I can use Portfolio.

  @EALC27497 @EAIV27050.uid @EAIV27462
  Scenario: Open Portfolio metrics capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27497 (Open Portfolio metrics) is invoked
    Then EAIV27462 (Program increment List) is not empty
