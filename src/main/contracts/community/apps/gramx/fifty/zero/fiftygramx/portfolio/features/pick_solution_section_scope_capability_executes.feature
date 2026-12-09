# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section scope to work so I can use Portfolio.

  @EALC27217 @EAIV27199
  Scenario: Pick solution section scope capability executes
    Given the Portfolio eApp is open
    When capability EALC27217 (Pick solution section scope) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
