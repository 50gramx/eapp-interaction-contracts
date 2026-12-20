# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Product Vision to work so I can use Portfolio.

  @EALC27263 @EAIV27050.uid @EAIV27234
  Scenario: Open Product Vision capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27263 (Open Product Vision) is invoked
    Then EAIV27234 (Product List) is not empty
