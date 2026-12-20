# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section benefits to work so I can use Portfolio.

  @EALC27223 @EAIV27199
  Scenario: Pick solution section benefits capability executes
    Given the Portfolio eApp is open
    When capability EALC27223 (Pick solution section benefits) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
