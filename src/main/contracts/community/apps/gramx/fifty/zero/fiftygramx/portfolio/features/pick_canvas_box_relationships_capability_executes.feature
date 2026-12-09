# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box relationships to work so I can use Portfolio.

  @EALC27148 @EAIV27146
  Scenario: Pick canvas box relationships capability executes
    Given the Portfolio eApp is open
    When capability EALC27148 (Pick canvas box relationships) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
