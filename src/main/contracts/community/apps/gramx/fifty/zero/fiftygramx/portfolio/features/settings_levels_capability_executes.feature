# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Levels to work so I can use Portfolio.

  @EALC73301 @EAIV73272
  Scenario: Settings, Levels capability executes
    Given the Portfolio eApp is open
    When capability EALC73301 (Settings, Levels) is invoked
    Then EAIV73272 (Settings section shown) is not empty
