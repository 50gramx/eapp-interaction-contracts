# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Verified company to work so I can use Portfolio.

  @EALC73306 @EAIV73272
  Scenario: Settings, Verified company capability executes
    Given the Portfolio eApp is open
    When capability EALC73306 (Settings, Verified company) is invoked
    Then EAIV73272 (Settings section shown) is not empty
