# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Select Input to work so I can use Portfolio.

  @EALC27644 @EAIV27010
  Scenario: Select Input capability executes
    Given the Portfolio eApp is open
    When capability EALC27644 (Select Input) is invoked
    Then EAIV27010 (Current Item) is not empty
