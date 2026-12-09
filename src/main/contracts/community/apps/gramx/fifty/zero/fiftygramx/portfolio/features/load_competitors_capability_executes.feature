# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Load Competitors to work so I can use Portfolio.

  @EALC27188 @EAIV27173
  Scenario: Load Competitors capability executes
    Given the Portfolio eApp is open
    When capability EALC27188 (Load Competitors) is invoked
    Then EAIV27173 (Competitor List Answer) is not empty
