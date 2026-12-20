# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick context section environment to work so I can use Portfolio.

  @EALC27236 @EAIV27208
  Scenario: Pick context section environment capability executes
    Given the Portfolio eApp is open
    When capability EALC27236 (Pick context section environment) is invoked
    Then EAIV27208 (Solution Context Section Key) is not empty
