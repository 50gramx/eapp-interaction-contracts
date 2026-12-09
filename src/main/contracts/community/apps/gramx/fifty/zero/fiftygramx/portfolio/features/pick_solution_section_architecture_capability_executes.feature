# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section architecture to work so I can use Portfolio.

  @EALC27220 @EAIV27199
  Scenario: Pick solution section architecture capability executes
    Given the Portfolio eApp is open
    When capability EALC27220 (Pick solution section architecture) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
