# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Take a person off the run to work so I can use Portfolio.

  @EALC79039 @EAIV79032 @EAIV79033
  Scenario: Take a person off the run capability executes
    Given the Portfolio eApp is open
    When capability EALC79039 (Take a person off the run) is invoked
    Then EAIV79032 (Named Person) is not empty
    Then EAIV79033 (Named Person Action) is not empty
