# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick decision reject to work so I can use Portfolio.

  @EALC27211 @EAIV27190
  Scenario: Pick decision reject capability executes
    Given the Portfolio eApp is open
    When capability EALC27211 (Pick decision reject) is invoked
    Then EAIV27190 (Competitor Decision) is not empty
