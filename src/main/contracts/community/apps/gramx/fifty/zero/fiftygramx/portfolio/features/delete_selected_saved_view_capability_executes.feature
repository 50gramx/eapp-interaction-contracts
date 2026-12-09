# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Delete selected saved view to work so I can use Portfolio.

  @EALC27536 @EAIV27515 @EAIV27050.uid @EAIV27509 @EAIV27515
  Scenario: Delete selected saved view capability executes
    Given EAIV27515 (Selected saved view id) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27536 (Delete selected saved view) is invoked
    Then EAIV27509 (View Answer) is not empty
    Then EAIV27515 (Selected saved view id) is not empty
