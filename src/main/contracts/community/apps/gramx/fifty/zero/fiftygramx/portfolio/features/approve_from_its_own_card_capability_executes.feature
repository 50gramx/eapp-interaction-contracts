# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Approve from its own card to work so I can use Portfolio.

  @EALC73268 @EAIV73225 @EAIV27516 @EAIV27517
  Scenario: Approve from its own card capability executes
    Given the Portfolio eApp is open
    When capability EALC73268 (Approve from its own card) is invoked
    Then EAIV73225 (Selected Approval Title) is not empty
    Then EAIV27516 (Selected item id) is not empty
    Then EAIV27517 (Selected item kind) is not empty
