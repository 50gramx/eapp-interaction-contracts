# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Begin the step to work so I can use Portfolio.

  @EALC79030 @EAIV79034
  Scenario: Begin the step capability executes
    Given the Portfolio eApp is open
    When capability EALC79030 (Begin the step) is invoked
    Then EAIV79034 (Run Step Action) is not empty
