# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Roles to work so I can use Portfolio.

  @EALC73302 @EAIV73272
  Scenario: Settings, Roles capability executes
    Given the Portfolio eApp is open
    When capability EALC73302 (Settings, Roles) is invoked
    Then EAIV73272 (Settings section shown) is not empty
