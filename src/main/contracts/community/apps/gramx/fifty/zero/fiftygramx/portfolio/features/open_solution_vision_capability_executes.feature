# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Solution Vision to work so I can use Portfolio.

  @EALC27212 @EAIV27193
  Scenario: Open Solution Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27212 (Open Solution Vision) is invoked
    Then EAIV27193 (Solution List) is not empty
