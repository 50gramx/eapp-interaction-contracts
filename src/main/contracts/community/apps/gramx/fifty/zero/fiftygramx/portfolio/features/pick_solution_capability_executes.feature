# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution to work so I can use Portfolio.

  @EALC27213 @EAIV27198
  Scenario: Pick solution capability executes
    Given the Portfolio eApp is open
    When capability EALC27213 (Pick solution) is invoked
    Then EAIV27198 (Solution Id) is not empty
