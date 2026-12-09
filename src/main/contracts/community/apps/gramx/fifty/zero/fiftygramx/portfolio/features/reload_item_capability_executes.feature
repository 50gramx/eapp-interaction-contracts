# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Reload Item to work so I can use Portfolio.

  @EALC27011 @EAIV27010 @EAIV27191 @EAIV27011 @EAIV27013 @EAIV27054 @EAIV27059 @EAIV27071
  Scenario: Reload Item capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27011 (Reload Item) is invoked
    Then EAIV27191 (Save Refused) is not empty
    Then EAIV27011 (Current Status) is not empty
    Then EAIV27013 (Children) is not empty
    Then EAIV27054 (Item Detail) is not empty
    Then EAIV27059 (Cancel Reason) is not empty
    Then EAIV27071 (Why The Owner Changes) is not empty
