# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Add a stage to work so I can use Portfolio.

  @EALC76347 @EAIV76361 @EAIV76368
  Scenario: Add a stage capability executes
    Given the Portfolio eApp is open
    When capability EALC76347 (Add a stage) is invoked
    Then EAIV76361 (New Stage Base) is not empty
    Then EAIV76368 (Stage Change) is not empty
