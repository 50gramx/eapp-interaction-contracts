# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start company space from Jira to work so I can use Portfolio.

  @EALC27563 @EAIV27050.uid @EAIV27546 @EAIV27544
  Scenario: Start company space from Jira capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27546 (Space Key Text) is set to "hello from scenario test"
    When capability EALC27563 (Start company space from Jira) is invoked
    Then EAIV27544 (Space Start Answer) is not empty
