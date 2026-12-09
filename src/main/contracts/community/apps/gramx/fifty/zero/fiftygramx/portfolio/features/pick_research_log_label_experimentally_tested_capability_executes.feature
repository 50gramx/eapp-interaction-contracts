# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log label Experimentally tested to work so I can use Portfolio.

  @EALC27365 @EAIV27316
  Scenario: Pick Research log label Experimentally tested capability executes
    Given the Portfolio eApp is open
    When capability EALC27365 (Pick Research log label Experimentally tested) is invoked
    Then EAIV27316 (Research log Label) is not empty
