# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Booking to work so I can use Portfolio.

  @EALC73297 @EAIV27616
  Scenario: Open Booking capability executes
    Given the Portfolio eApp is open
    When capability EALC73297 (Open Booking) is invoked
    Then EAIV27616 (Ceremony Kind) is not empty
