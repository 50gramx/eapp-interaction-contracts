# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section overview to work so I can use Portfolio.

  @EALC27216 @EAIV27199
  Scenario: Pick solution section overview capability executes
    Given the Portfolio eApp is open
    When capability EALC27216 (Pick solution section overview) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
