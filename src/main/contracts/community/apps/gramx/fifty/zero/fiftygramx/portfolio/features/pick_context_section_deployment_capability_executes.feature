# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context section deployment to work so I can use Portfolio.

  @EALC27239 @EAIV27208
  Scenario: Pick context section deployment capability executes
    Given the Portfolio eApp is open
    When capability EALC27239 (Pick context section deployment) is invoked
    Then EAIV27208 (Solution Context Section Key) is not empty
