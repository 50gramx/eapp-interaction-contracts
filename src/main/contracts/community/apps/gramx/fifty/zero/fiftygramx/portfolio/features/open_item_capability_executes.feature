# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Item to work so I can use Portfolio.

  @EALC27010 @EAIV27010 @EAIV27010 @EAIV27011 @EAIV27013
  Scenario: Open Item capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27010 (Open Item) is invoked
    Then EAIV27010 (Current Item) is not empty
    Then EAIV27011 (Current Status) is not empty
    Then EAIV27013 (Children) is not empty
