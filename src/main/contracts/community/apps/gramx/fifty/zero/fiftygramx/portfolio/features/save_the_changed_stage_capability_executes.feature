# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save the changed stage to work so I can use Portfolio.

  @EALC76346 @EAIV76368
  Scenario: Save the changed stage capability executes
    Given the Portfolio eApp is open
    When capability EALC76346 (Save the changed stage) is invoked
    Then EAIV76368 (Stage Change) is not empty
