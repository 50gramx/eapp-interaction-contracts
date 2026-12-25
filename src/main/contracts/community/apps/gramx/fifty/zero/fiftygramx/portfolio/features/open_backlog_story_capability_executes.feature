# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open backlog story to work so I can use Portfolio.

  @EALC27538 @EAIV27010 @EAIV73263
  Scenario: Open backlog story capability executes
    Given the Portfolio eApp is open
    When capability EALC27538 (Open backlog story) is invoked
    Then EAIV27010 (Current Item) is not empty
    Then EAIV73263 (Item Tab) is not empty
