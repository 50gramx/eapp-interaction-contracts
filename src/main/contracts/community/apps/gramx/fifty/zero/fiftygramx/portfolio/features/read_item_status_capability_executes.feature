# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Read Item Status to work so I can use Portfolio.

  @EALC73239 @EAIV27010 @EAIV27011
  Scenario: Read Item Status capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC73239 (Read Item Status) is invoked
    Then EAIV27011 (Current Status) is not empty
