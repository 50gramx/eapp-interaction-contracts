# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Invoices to work so I can use Pay.

  @EALC64354 @EAIV64221
  Scenario: Load Invoices capability executes
    Given the Pay eApp is open
    When capability EALC64354 (Load Invoices) is invoked
    Then EAIV64221 (Invoices Answer) is not empty
