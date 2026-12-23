# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Keep Story to work so I can use Portfolio.

  @EALC31305 @EAIV31316
  Scenario: Keep Story capability executes
    Given the Portfolio eApp is open
    When capability EALC31305 (Keep Story) is invoked
    Then EAIV31316 (Edit Leave Out) is not empty
