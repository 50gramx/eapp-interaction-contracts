# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Evo Record to work so I can use Portfolio.

  @EALC27679 @EAIV27687
  Scenario: Load Evo Record capability executes
    Given the Portfolio eApp is open
    When capability EALC27679 (Load Evo Record) is invoked
    Then EAIV27687 (Record Answer) is not empty
