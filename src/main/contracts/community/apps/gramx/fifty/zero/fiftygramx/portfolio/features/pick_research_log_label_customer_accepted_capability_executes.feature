# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log label Customer accepted to work so I can use Portfolio.

  @EALC27368 @EAIV27316
  Scenario: Pick Research log label Customer accepted capability executes
    Given the Portfolio eApp is open
    When capability EALC27368 (Pick Research log label Customer accepted) is invoked
    Then EAIV27316 (Research log Label) is not empty
