# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Payout onboarding to work so I can use Pay.

  @EALC64369 @EAIV64226
  Scenario: Load Payout onboarding capability executes
    Given the Pay eApp is open
    When capability EALC64369 (Load Payout onboarding) is invoked
    Then EAIV64226 (Payout onboarding Answer) is not empty
