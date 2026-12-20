# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want No go on the selected epic to work so I can use Portfolio.

  @EALC27544 @EAIV27516 @EAIV27050.uid @EAIV27518 @EAIV27520
  Scenario: No go on the selected epic capability executes
    Given EAIV27516 (Selected item id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27518 (Decision reason) is set to "test-value"
    When capability EALC27544 (No go on the selected epic) is invoked
    Then EAIV27520 (Epic decision answer) is not empty
