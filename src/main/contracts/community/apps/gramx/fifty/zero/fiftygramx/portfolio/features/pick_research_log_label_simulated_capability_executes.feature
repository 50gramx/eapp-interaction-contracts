# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log label Simulated to work so I can use Portfolio.

  @EALC27364 @EAIV27316
  Scenario: Pick Research log label Simulated capability executes
    Given the Portfolio eApp is open
    When capability EALC27364 (Pick Research log label Simulated) is invoked
    Then EAIV27316 (Research log Label) is not empty
