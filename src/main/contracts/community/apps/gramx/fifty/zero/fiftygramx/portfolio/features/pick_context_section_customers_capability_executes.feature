# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context section customers to work so I can use Portfolio.

  @EALC27235 @EAIV27208
  Scenario: Pick context section customers capability executes
    Given the Portfolio eApp is open
    When capability EALC27235 (Pick context section customers) is invoked
    Then EAIV27208 (Solution Context Section Key) is not empty
