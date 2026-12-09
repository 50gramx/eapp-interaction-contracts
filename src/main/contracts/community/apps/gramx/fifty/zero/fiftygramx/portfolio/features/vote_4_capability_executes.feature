# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote 4 to work so I can use Portfolio.

  @EALC27615 @EAIV27595
  Scenario: Vote 4 capability executes
    Given the Portfolio eApp is open
    When capability EALC27615 (Vote 4) is invoked
    Then EAIV27595 (Vote Score) is not empty
