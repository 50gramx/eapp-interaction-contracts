# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open the last step again to work so I can use Portfolio.

  @EALC79033 @EAIV79034
  Scenario: Open the last step again capability executes
    Given the Portfolio eApp is open
    When capability EALC79033 (Open the last step again) is invoked
    Then EAIV79034 (Run Step Action) is not empty
