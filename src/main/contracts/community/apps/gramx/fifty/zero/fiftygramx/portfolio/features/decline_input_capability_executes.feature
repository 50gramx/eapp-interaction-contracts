# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Decline Input to work so I can use Portfolio.

  @EALC27646 @EAIV27010 @EAIV27050.uid @EAIV27636 @EAIV27628
  Scenario: Decline Input capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27636 (Input Reason) is set to "test-value"
    When capability EALC27646 (Decline Input) is invoked
    Then EAIV27628 (Strategy Answer) is not empty
