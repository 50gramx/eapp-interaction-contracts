# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open New Story to work so I can use Portfolio.

  @EALC31320 @EAIV27023
  Scenario: Open New Story capability executes
    Given the Portfolio eApp is open
    When capability EALC31320 (Open New Story) is invoked
    Then EAIV27023 (New Parent Level) is not empty
