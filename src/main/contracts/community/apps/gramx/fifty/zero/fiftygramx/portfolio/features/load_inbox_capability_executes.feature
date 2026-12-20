# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Inbox to work so I can use Portfolio.

  @EALC27112 @EAIV27050.uid @EAIV27111 @EAIV27113
  Scenario: Load Inbox capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27111 (Inbox Section) is set to "test-value"
    When capability EALC27112 (Load Inbox) is invoked
    Then EAIV27113 (Inbox Answer) is not empty
