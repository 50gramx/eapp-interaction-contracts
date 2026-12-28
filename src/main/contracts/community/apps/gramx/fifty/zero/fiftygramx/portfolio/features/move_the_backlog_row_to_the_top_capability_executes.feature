# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Move The Backlog Row To The Top to work so I can use Portfolio.

  @EALC76004 @EAIV27526
  Scenario: Move The Backlog Row To The Top capability executes
    Given the Portfolio eApp is open
    When capability EALC76004 (Move The Backlog Row To The Top) is invoked
    Then EAIV27526 (Rank answer) is not empty
