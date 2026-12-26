# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Settings, Documents to work so I can use Portfolio.

  @EALC73304 @EAIV73272
  Scenario: Settings, Documents capability executes
    Given the Portfolio eApp is open
    When capability EALC73304 (Settings, Documents) is invoked
    Then EAIV73272 (Settings section shown) is not empty
