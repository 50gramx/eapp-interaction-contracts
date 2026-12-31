# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want The wait is over to work so I can use Portfolio.

  @EALC79035 @EAIV79034
  Scenario: The wait is over capability executes
    Given the Portfolio eApp is open
    When capability EALC79035 (The wait is over) is invoked
    Then EAIV79034 (Run Step Action) is not empty
