# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept This Story to work so I can use Portfolio.

  @EALC73238 @EAIV73204
  Scenario: Accept This Story capability executes
    Given the Portfolio eApp is open
    When capability EALC73238 (Accept This Story) is invoked
    Then EAIV73204 (Where The Open Story Goes) is not empty
