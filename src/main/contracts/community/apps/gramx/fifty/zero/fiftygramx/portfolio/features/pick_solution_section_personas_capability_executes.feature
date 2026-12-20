# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section personas to work so I can use Portfolio.

  @EALC27222 @EAIV27199
  Scenario: Pick solution section personas capability executes
    Given the Portfolio eApp is open
    When capability EALC27222 (Pick solution section personas) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
