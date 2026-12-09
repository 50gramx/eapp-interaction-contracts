# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log label Operational to work so I can use Portfolio.

  @EALC27369 @EAIV27316
  Scenario: Pick Research log label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27369 (Pick Research log label Operational) is invoked
    Then EAIV27316 (Research log Label) is not empty
