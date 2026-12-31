# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Name a person on the run to work so I can use Portfolio.

  @EALC79038 @EAIV79032 @EAIV79033
  Scenario: Name a person on the run capability executes
    Given the Portfolio eApp is open
    When capability EALC79038 (Name a person on the run) is invoked
    Then EAIV79032 (Named Person) is not empty
    Then EAIV79033 (Named Person Action) is not empty
