# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done section Definition of Done: solution to work so I can use Portfolio.

  @EALC27435 @EAIV27394
  Scenario: Pick Definition of Done section Definition of Done: solution capability executes
    Given the Portfolio eApp is open
    When capability EALC27435 (Pick Definition of Done section Definition of Done: solution) is invoked
    Then EAIV27394 (Definition of Done Section Key) is not empty
