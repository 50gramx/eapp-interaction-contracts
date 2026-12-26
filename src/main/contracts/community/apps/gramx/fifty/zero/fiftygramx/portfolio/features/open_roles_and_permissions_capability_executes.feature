# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open roles and permissions to work so I can use Portfolio.

  @EALC27558 @EAIV73272
  Scenario: Open roles and permissions capability executes
    Given the Portfolio eApp is open
    When capability EALC27558 (Open roles and permissions) is invoked
    Then EAIV73272 (Settings section shown) is not empty
