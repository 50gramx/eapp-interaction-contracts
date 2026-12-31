# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Name who approves it to work so I can use Portfolio.

  @EALC79020 @EAIV79036 @EAIV79032
  Scenario: Name who approves it capability executes
    Given the Portfolio eApp is open
    When capability EALC79020 (Name who approves it) is invoked
    Then EAIV79036 (SOP Set Person Field) is not empty
    Then EAIV79032 (Named Person) is not empty
