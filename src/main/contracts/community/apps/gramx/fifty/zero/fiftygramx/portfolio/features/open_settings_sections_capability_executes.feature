# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open settings sections to work so I can use Portfolio.

  @EALC27572 @EAIV73272
  Scenario: Open settings sections capability executes
    Given the Portfolio eApp is open
    When capability EALC27572 (Open settings sections) is invoked
    Then EAIV73272 (Settings section shown) is not empty
