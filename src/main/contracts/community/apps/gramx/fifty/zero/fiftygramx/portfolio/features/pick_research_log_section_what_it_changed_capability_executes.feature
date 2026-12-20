# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Research log section What it changed to work so I can use Portfolio.

  @EALC27361 @EAIV27313
  Scenario: Pick Research log section What it changed capability executes
    Given the Portfolio eApp is open
    When capability EALC27361 (Pick Research log section What it changed) is invoked
    Then EAIV27313 (Research log Section Key) is not empty
