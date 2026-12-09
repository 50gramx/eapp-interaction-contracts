# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section features to work so I can use Portfolio.

  @EALC27221 @EAIV27199
  Scenario: Pick solution section features capability executes
    Given the Portfolio eApp is open
    When capability EALC27221 (Pick solution section features) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
