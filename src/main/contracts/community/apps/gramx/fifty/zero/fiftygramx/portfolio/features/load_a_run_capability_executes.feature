# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load a run to work so I can use Portfolio.

  @EALC79029 @EAIV27050.uid @EAIV79014 @EAIV79006
  Scenario: Load a run capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79014 (Open Run Id) is set to "test-value"
    When capability EALC79029 (Load a run) is invoked
    Then EAIV79006 (Run Answer) is not empty
