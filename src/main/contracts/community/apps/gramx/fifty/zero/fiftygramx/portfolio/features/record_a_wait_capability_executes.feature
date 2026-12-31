# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Record a wait to work so I can use Portfolio.

  @EALC79034 @EAIV79034
  Scenario: Record a wait capability executes
    Given the Portfolio eApp is open
    When capability EALC79034 (Record a wait) is invoked
    Then EAIV79034 (Run Step Action) is not empty
