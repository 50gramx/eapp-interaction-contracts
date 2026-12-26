# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Agents to work so I can use Portfolio.

  @EALC73305 @EAIV73272
  Scenario: Settings, Agents capability executes
    Given the Portfolio eApp is open
    When capability EALC73305 (Settings, Agents) is invoked
    Then EAIV73272 (Settings section shown) is not empty
