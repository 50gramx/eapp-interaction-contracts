# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, General to work so I can use Portfolio.

  @EALC73300 @EAIV73272
  Scenario: Settings, General capability executes
    Given the Portfolio eApp is open
    When capability EALC73300 (Settings, General) is invoked
    Then EAIV73272 (Settings section shown) is not empty
