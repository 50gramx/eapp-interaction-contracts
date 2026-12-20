# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick proposal field price to work so I can use Portfolio.

  @EALC27204 @EAIV27186
  Scenario: Pick proposal field price capability executes
    Given the Portfolio eApp is open
    When capability EALC27204 (Pick proposal field price) is invoked
    Then EAIV27186 (Competitor Field) is not empty
