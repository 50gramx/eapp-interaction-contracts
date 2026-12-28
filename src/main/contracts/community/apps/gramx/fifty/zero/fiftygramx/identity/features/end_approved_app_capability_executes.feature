# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want End Approved App to work so I can use Sign-in.

  @EALC31330 @EAIV31336
  Scenario: End Approved App capability executes
    Given the Sign-in eApp is open
    When capability EALC31330 (End Approved App) is invoked
    Then EAIV31336 (Approval End Answer) is not empty
