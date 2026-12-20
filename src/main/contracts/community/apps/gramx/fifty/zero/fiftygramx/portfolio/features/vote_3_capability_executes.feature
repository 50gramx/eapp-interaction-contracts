# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote 3 to work so I can use Portfolio.

  @EALC27614 @EAIV27595
  Scenario: Vote 3 capability executes
    Given the Portfolio eApp is open
    When capability EALC27614 (Vote 3) is invoked
    Then EAIV27595 (Vote Score) is not empty
