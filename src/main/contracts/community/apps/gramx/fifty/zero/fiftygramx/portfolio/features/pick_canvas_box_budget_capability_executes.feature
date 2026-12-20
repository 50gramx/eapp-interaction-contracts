# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box budget to work so I can use Portfolio.

  @EALC27149 @EAIV27146
  Scenario: Pick canvas box budget capability executes
    Given the Portfolio eApp is open
    When capability EALC27149 (Pick canvas box budget) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
