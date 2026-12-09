# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick canvas box kpis_revenue to work so I can use Portfolio.

  @EALC27150 @EAIV27146
  Scenario: Pick canvas box kpis_revenue capability executes
    Given the Portfolio eApp is open
    When capability EALC27150 (Pick canvas box kpis_revenue) is invoked
    Then EAIV27146 (Canvas Box Key) is not empty
