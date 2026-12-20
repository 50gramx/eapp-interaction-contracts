# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick decision accept to work so I can use Portfolio.

  @EALC27210 @EAIV27190
  Scenario: Pick decision accept capability executes
    Given the Portfolio eApp is open
    When capability EALC27210 (Pick decision accept) is invoked
    Then EAIV27190 (Competitor Decision) is not empty
