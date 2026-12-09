# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log label Vision to work so I can use Portfolio.

  @EALC27362 @EAIV27316
  Scenario: Pick Research log label Vision capability executes
    Given the Portfolio eApp is open
    When capability EALC27362 (Pick Research log label Vision) is invoked
    Then EAIV27316 (Research log Label) is not empty
