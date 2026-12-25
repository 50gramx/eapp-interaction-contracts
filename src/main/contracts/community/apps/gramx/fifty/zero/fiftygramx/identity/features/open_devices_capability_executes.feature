# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Open Devices to work so I can use Sign-in.

  @EALC31323 @EAIV31323
  Scenario: Open Devices capability executes
    Given the Sign-in eApp is open
    When capability EALC31323 (Open Devices) is invoked
    Then EAIV31323 (My Grams Answer) is not empty
