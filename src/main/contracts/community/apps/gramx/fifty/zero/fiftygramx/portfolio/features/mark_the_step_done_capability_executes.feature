# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Mark the step done to work so I can use Portfolio.

  @EALC79031 @EAIV79034
  Scenario: Mark the step done capability executes
    Given the Portfolio eApp is open
    When capability EALC79031 (Mark the step done) is invoked
    Then EAIV79034 (Run Step Action) is not empty
