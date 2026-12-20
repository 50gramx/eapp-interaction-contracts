# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log section Findings to work so I can use Portfolio.

  @EALC27360 @EAIV27313
  Scenario: Pick Research log section Findings capability executes
    Given the Portfolio eApp is open
    When capability EALC27360 (Pick Research log section Findings) is invoked
    Then EAIV27313 (Research log Section Key) is not empty
