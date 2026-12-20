# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field x to work so I can use Portfolio.

  @EALC27208 @EAIV27186
  Scenario: Pick proposal field x capability executes
    Given the Portfolio eApp is open
    When capability EALC27208 (Pick proposal field x) is invoked
    Then EAIV27186 (Competitor Field) is not empty
