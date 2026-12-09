# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Program increment to work so I can use Portfolio.

  @EALC27499 @EAIV27467
  Scenario: Pick Program increment capability executes
    Given the Portfolio eApp is open
    When capability EALC27499 (Pick Program increment) is invoked
    Then EAIV27467 (Portfolio metrics Id) is not empty
