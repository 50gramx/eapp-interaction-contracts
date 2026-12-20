# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want No go on the selected release to work so I can use Portfolio.

  @EALC27546 @EAIV27516 @EAIV27050.uid @EAIV27518 @EAIV27527
  Scenario: No go on the selected release capability executes
    Given EAIV27516 (Selected item id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27518 (Decision reason) is set to "test-value"
    When capability EALC27546 (No go on the selected release) is invoked
    Then EAIV27527 (Release decision answer) is not empty
