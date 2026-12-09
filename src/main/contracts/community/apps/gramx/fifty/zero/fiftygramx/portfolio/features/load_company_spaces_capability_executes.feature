# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load company spaces to work so I can use Portfolio.

  @EALC27559 @EAIV27050.uid @EAIV27540
  Scenario: Load company spaces capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27559 (Load company spaces) is invoked
    Then EAIV27540 (Space List) is not empty
