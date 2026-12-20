# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Vote 5 to work so I can use Portfolio.

  @EALC27616 @EAIV27595
  Scenario: Vote 5 capability executes
    Given the Portfolio eApp is open
    When capability EALC27616 (Vote 5) is invoked
    Then EAIV27595 (Vote Score) is not empty
