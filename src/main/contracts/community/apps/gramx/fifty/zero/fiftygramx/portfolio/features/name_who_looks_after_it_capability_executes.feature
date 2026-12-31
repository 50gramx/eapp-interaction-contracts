# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Name who looks after it to work so I can use Portfolio.

  @EALC79019 @EAIV79036 @EAIV79032
  Scenario: Name who looks after it capability executes
    Given the Portfolio eApp is open
    When capability EALC79019 (Name who looks after it) is invoked
    Then EAIV79036 (SOP Set Person Field) is not empty
    Then EAIV79032 (Named Person) is not empty
