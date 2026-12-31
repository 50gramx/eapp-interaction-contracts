# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Data to work so I can use Portfolio.

  @EALC76341 @EAIV73272
  Scenario: Settings, Data capability executes
    Given the Portfolio eApp is open
    When capability EALC76341 (Settings, Data) is invoked
    Then EAIV73272 (Settings section shown) is not empty
