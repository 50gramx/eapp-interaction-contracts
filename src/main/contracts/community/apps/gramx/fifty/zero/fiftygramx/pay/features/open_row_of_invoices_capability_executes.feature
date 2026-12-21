# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Open row of Invoices to work so I can use Pay.

  @EALC64386 @EAIV64890
  Scenario: Open row of Invoices capability executes
    Given the Pay eApp is open
    When capability EALC64386 (Open row of Invoices) is invoked
    Then EAIV64890 (Selected Id) is not empty
