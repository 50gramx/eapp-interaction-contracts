# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context section regulation to work so I can use Portfolio.

  @EALC27238 @EAIV27208
  Scenario: Pick context section regulation capability executes
    Given the Portfolio eApp is open
    When capability EALC27238 (Pick context section regulation) is invoked
    Then EAIV27208 (Solution Context Section Key) is not empty
