# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load SOPs to work so I can use Portfolio.

  @EALC79001 @EAIV27050.uid @EAIV79003
  Scenario: Load SOPs capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC79001 (Load SOPs) is invoked
    Then EAIV79003 (SOP List Answer) is not empty
