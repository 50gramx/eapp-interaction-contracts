# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sign-in
  # As a user, I want Read Approved Apps to work so I can use Sign-in.

  @EALC31329 @EAIV31334
  Scenario: Read Approved Apps capability executes
    Given the Sign-in eApp is open
    When capability EALC31329 (Read Approved Apps) is invoked
    Then EAIV31334 (Approvals List Answer) is not empty
