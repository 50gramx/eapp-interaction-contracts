# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Select sprint to work so I can use Portfolio.

  @EALC27540 @EAIV27516 @EAIV27517
  Scenario: Select sprint capability executes
    Given the Portfolio eApp is open
    When capability EALC27540 (Select sprint) is invoked
    Then EAIV27516 (Selected item id) is not empty
    Then EAIV27517 (Selected item kind) is not empty
