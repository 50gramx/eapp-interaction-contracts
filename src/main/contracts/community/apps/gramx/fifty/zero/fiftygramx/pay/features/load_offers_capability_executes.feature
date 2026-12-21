# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Offers to work so I can use Pay.

  @EALC64360 @EAIV64224
  Scenario: Load Offers capability executes
    Given the Pay eApp is open
    When capability EALC64360 (Load Offers) is invoked
    Then EAIV64224 (Offers Answer) is not empty
