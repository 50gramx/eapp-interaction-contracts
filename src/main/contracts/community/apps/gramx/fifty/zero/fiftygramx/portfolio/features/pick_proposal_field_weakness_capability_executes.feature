# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field weakness to work so I can use Portfolio.

  @EALC27206 @EAIV27186
  Scenario: Pick proposal field weakness capability executes
    Given the Portfolio eApp is open
    When capability EALC27206 (Pick proposal field weakness) is invoked
    Then EAIV27186 (Competitor Field) is not empty
