# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box revenue_streams to work so I can use Portfolio.

  @EALC27155 @EAIV27146
  Scenario: Pick canvas box revenue_streams capability executes
    Given the Portfolio eApp is open
    When capability EALC27155 (Pick canvas box revenue_streams) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
