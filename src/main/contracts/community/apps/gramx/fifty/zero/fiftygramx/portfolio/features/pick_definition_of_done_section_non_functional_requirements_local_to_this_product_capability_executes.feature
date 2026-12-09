# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Definition of Done section Non-functional requirements (local to this product) to work so I can use Portfolio.

  @EALC27432 @EAIV27394
  Scenario: Pick Definition of Done section Non-functional requirements (local to this product) capability executes
    Given the Portfolio eApp is open
    When capability EALC27432 (Pick Definition of Done section Non-functional requirements (local to this product)) is invoked
    Then EAIV27394 (Definition of Done Section Key) is not empty
