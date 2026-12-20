# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote 2 to work so I can use Portfolio.

  @EALC27613 @EAIV27595
  Scenario: Vote 2 capability executes
    Given the Portfolio eApp is open
    When capability EALC27613 (Vote 2) is invoked
    Then EAIV27595 (Vote Score) is not empty
