# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box value_streams to work so I can use Portfolio.

  @EALC27144 @EAIV27146
  Scenario: Pick canvas box value_streams capability executes
    Given the Portfolio eApp is open
    When capability EALC27144 (Pick canvas box value_streams) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
