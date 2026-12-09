# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move To To Do to work so I can use Portfolio.

  @EALC31101 @EAIV31102 @EAIV27050.uid @EAIV31104 @EAIV31101
  Scenario: Move To To Do capability executes
    Given EAIV31102 (Story To Move) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV31104 (Move Reason) is set to "test-value"
    When capability EALC31101 (Move To To Do) is invoked
    Then EAIV31101 (Move Story Answer) is not empty
