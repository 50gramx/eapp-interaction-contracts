# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Item to work so I can use Portfolio.

  @EALC27010 @EAIV27010 @EAIV73263
  Scenario: Open Item capability executes
    Given the Portfolio eApp is open
    When capability EALC27010 (Open Item) is invoked
    Then EAIV27010 (Current Item) is not empty
    Then EAIV73263 (Item Tab) is not empty
