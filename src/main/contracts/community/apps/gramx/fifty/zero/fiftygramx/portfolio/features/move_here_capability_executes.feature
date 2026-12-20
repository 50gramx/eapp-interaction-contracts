# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move Here to work so I can use Portfolio.

  @EALC27081 @EAIV27010 @EAIV27054.eamvt27047 @EAIV27075
  Scenario: Move Here capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27054.eamvt27047 (EAIV27054.eamvt27047) is set to "test-value"
    When capability EALC27081 (Move Here) is invoked
    Then EAIV27075 (Change Answer) is not empty
