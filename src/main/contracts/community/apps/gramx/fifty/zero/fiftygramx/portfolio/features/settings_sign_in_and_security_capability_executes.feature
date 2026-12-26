# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Sign-in and security to work so I can use Portfolio.

  @EALC73303 @EAIV73272
  Scenario: Settings, Sign-in and security capability executes
    Given the Portfolio eApp is open
    When capability EALC73303 (Settings, Sign-in and security) is invoked
    Then EAIV73272 (Settings section shown) is not empty
