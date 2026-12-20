# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done section Definition of Done: release train to work so I can use Portfolio.

  @EALC27434 @EAIV27394
  Scenario: Pick Definition of Done section Definition of Done: release train capability executes
    Given the Portfolio eApp is open
    When capability EALC27434 (Pick Definition of Done section Definition of Done: release train) is invoked
    Then EAIV27394 (Definition of Done Section Key) is not empty
