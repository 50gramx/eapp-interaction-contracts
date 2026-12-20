# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution context to work so I can use Portfolio.

  @EALC27233 @EAIV27198
  Scenario: Pick solution context capability executes
    Given the Portfolio eApp is open
    When capability EALC27233 (Pick solution context) is invoked
    Then EAIV27198 (Solution Id) is not empty
