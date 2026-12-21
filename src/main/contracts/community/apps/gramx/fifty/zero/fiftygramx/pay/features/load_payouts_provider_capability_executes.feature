# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Payouts (provider) to work so I can use Pay.

  @EALC64367 @EAIV64225
  Scenario: Load Payouts (provider) capability executes
    Given the Pay eApp is open
    When capability EALC64367 (Load Payouts (provider)) is invoked
    Then EAIV64225 (Payouts (provider) Answer) is not empty
