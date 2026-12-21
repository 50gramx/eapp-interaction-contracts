# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Receipts to work so I can use Pay.

  @EALC64288 @EAIV64205
  Scenario: Load Receipts capability executes
    Given the Pay eApp is open
    When capability EALC64288 (Load Receipts) is invoked
    Then EAIV64205 (Receipts Answer) is not empty
