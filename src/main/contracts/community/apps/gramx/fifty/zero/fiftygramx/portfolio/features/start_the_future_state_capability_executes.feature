# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start The Future State to work so I can use Portfolio.

  @EALC27142 @EAIV27050.uid @EAIV27145 @EAIV27143
  Scenario: Start The Future State capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27145 (Canvas Revision) is set to "test-value"
    When capability EALC27142 (Start The Future State) is invoked
    Then EAIV27143 (Canvas Answer) is not empty
