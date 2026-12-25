# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Read Account As The Page Opens to work so I can use Sign-in.

  @EALC31322 @EAIV31025
  Scenario: Read Account As The Page Opens capability executes
    Given the Sign-in eApp is open
    When capability EALC31322 (Read Account As The Page Opens) is invoked
    Then EAIV31025 (Account Record Answer) is not empty
