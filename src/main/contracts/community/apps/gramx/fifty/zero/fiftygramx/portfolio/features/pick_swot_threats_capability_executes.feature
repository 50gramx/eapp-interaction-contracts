# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick swot threats to work so I can use Portfolio.

  @EALC27175 @EAIV27171
  Scenario: Pick swot threats capability executes
    Given the Portfolio eApp is open
    When capability EALC27175 (Pick swot threats) is invoked
    Then EAIV27171 (SWOT Entry Id) is not empty
