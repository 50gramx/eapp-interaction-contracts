# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context section interfaces to work so I can use Portfolio.

  @EALC27237 @EAIV27208
  Scenario: Pick context section interfaces capability executes
    Given the Portfolio eApp is open
    When capability EALC27237 (Pick context section interfaces) is invoked
    Then EAIV27208 (Solution Context Section Key) is not empty
