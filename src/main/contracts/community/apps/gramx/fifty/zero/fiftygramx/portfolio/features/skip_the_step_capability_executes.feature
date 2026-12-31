# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Skip the step to work so I can use Portfolio.

  @EALC79032 @EAIV79034
  Scenario: Skip the step capability executes
    Given the Portfolio eApp is open
    When capability EALC79032 (Skip the step) is invoked
    Then EAIV79034 (Run Step Action) is not empty
