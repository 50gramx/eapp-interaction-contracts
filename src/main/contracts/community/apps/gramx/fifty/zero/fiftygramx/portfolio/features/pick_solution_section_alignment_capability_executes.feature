# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick solution section alignment to work so I can use Portfolio.

  @EALC27219 @EAIV27199
  Scenario: Pick solution section alignment capability executes
    Given the Portfolio eApp is open
    When capability EALC27219 (Pick solution section alignment) is invoked
    Then EAIV27199 (Solution Section Key) is not empty
