# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open a run to work so I can use Portfolio.

  @EALC79028 @EAIV79014
  Scenario: Open a run capability executes
    Given the Portfolio eApp is open
    When capability EALC79028 (Open a run) is invoked
    Then EAIV79014 (Open Run Id) is not empty
