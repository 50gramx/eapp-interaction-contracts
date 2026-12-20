# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution intent to work so I can use Portfolio.

  @EALC27252 @EAIV27198
  Scenario: Pick solution intent capability executes
    Given the Portfolio eApp is open
    When capability EALC27252 (Pick solution intent) is invoked
    Then EAIV27198 (Solution Id) is not empty
