# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Cancel Item to work so I can use Portfolio.

  @EALC27082 @EAIV27010 @EAIV27059 @EAIV27054.eamvt27047 @EAIV27075
  Scenario: Cancel Item capability executes
    Given EAIV27010 (Current Item) is set to "test-value"
    And EAIV27059 (Cancel Reason) is set to "test-value"
    And EAIV27054.eamvt27047 (EAIV27054.eamvt27047) is set to "test-value"
    When capability EALC27082 (Cancel Item) is invoked
    Then EAIV27075 (Change Answer) is not empty
