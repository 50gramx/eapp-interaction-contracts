# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick vision label Operational to work so I can use Portfolio.

  @EALC27139 @EAIV27141
  Scenario: Pick vision label Operational capability executes
    Given the Portfolio eApp is open
    When capability EALC27139 (Pick vision label Operational) is invoked
    Then EAIV27141 (Vision Label) is not empty
