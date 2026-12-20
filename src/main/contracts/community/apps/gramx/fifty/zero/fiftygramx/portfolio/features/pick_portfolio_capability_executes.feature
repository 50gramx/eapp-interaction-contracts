# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Portfolio to work so I can use Portfolio.

  @EALC27515 @EAIV27482
  Scenario: Pick Portfolio capability executes
    Given the Portfolio eApp is open
    When capability EALC27515 (Pick Portfolio) is invoked
    Then EAIV27482 (TOWS strategies Id) is not empty
