# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Approvals and delegations to work so I can use Pay.

  @EALC64372 @EAIV64227
  Scenario: Load Approvals and delegations capability executes
    Given the Pay eApp is open
    When capability EALC64372 (Load Approvals and delegations) is invoked
    Then EAIV64227 (Approvals and delegations Answer) is not empty
