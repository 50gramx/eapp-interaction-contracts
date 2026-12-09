# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add PI Objective to work so I can use Portfolio.

  @EALC27608 @EAIV27010 @EAIV27050.uid @EAIV27588 @EAIV27589 @EAIV27591 @EAIV27592 @EAIV27587
  Scenario: Add PI Objective capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27588 (Objective Team) is set to "test-value"
    And EAIV27589 (Objective Text) is set to "hello from scenario test"
    And EAIV27591 (Objective Value) is set to "test-value"
    And EAIV27592 (Objective Committed) is set to "test-value"
    When capability EALC27608 (Add PI Objective) is invoked
    Then EAIV27587 (Objective Answer) is not empty
