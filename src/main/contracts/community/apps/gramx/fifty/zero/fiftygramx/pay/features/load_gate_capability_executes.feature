# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Pay
  # As a user, I want Load Gate to work so I can use Pay.

  @EALC64280 @EAIV64201
  Scenario: Load Gate capability executes
    Given the Pay eApp is open
    When capability EALC64280 (Load Gate) is invoked
    Then EAIV64201 (Gate Answer) is not empty
