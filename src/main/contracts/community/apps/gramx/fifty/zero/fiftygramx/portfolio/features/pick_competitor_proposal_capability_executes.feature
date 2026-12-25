# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick competitor proposal to work so I can use Portfolio.

  @EALC73257 @EAIV27189
  Scenario: Pick competitor proposal capability executes
    Given the Portfolio eApp is open
    When capability EALC73257 (Pick competitor proposal) is invoked
    Then EAIV27189 (Competitor Proposal Id) is not empty
