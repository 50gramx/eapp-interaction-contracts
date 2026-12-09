# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Value streams to work so I can use Portfolio.

  @EALC27464 @EAIV27050.uid @EAIV27420
  Scenario: Open Value streams capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27464 (Open Value streams) is invoked
    Then EAIV27420 (Value stream List) is not empty
