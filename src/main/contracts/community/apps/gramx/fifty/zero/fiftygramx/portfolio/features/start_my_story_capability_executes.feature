# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Start My Story to work so I can use Portfolio.

  @EALC73236 @EAIV73204
  Scenario: Start My Story capability executes
    Given the Portfolio eApp is open
    When capability EALC73236 (Start My Story) is invoked
    Then EAIV73204 (Where The Open Story Goes) is not empty
