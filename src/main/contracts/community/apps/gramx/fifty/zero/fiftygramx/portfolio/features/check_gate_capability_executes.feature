# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Check Gate to work so I can use Portfolio.

  @EALC27050 @EAIV27010 @EAIV27045
  Scenario: Check Gate capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    When capability EALC27050 (Check Gate) is invoked
    Then EAIV27045 (Gate Answer) is not empty
