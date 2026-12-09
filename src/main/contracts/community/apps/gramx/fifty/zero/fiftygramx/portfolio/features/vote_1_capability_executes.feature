# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote 1 to work so I can use Portfolio.

  @EALC27612 @EAIV27595
  Scenario: Vote 1 capability executes
    Given the Portfolio eApp is open
    When capability EALC27612 (Vote 1) is invoked
    Then EAIV27595 (Vote Score) is not empty
