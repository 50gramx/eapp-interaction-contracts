# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box channels to work so I can use Portfolio.

  @EALC27147 @EAIV27146
  Scenario: Pick canvas box channels capability executes
    Given the Portfolio eApp is open
    When capability EALC27147 (Pick canvas box channels) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
