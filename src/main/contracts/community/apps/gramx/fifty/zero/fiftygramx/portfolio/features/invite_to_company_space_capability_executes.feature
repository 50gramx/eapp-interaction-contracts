# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Invite to company space to work so I can use Portfolio.

  @EALC27561 @EAIV27050.uid @EAIV27546 @EAIV27550 @EAIV27551 @EAIV27542
  Scenario: Invite to company space capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27546 (Space Key Text) is set to "hello from scenario test"
    And EAIV27550 (Invite Contact Text) is set to "hello from scenario test"
    And EAIV27551 (Invite Kind Text) is set to "hello from scenario test"
    When capability EALC27561 (Invite to company space) is invoked
    Then EAIV27542 (Space Invite Answer) is not empty
