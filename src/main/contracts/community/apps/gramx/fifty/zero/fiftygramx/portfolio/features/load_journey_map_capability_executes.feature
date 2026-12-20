# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Journey map to work so I can use Portfolio.

  @EALC27319 @EAIV27288 @EAIV27050.uid @EAIV27284
  Scenario: Load Journey map capability executes
    Given EAIV27288 (Journey map Id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27319 (Load Journey map) is invoked
    Then EAIV27284 (Journey map Vision) is not empty
