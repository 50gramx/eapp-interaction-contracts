# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Top up: UPI QR to work so I can use Pay.

  @EALC64338 @EAIV64217
  Scenario: Load Top up: UPI QR capability executes
    Given the Pay eApp is open
    When capability EALC64338 (Load Top up: UPI QR) is invoked
    Then EAIV64217 (Top up: UPI QR Answer) is not empty
