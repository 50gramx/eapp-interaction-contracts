# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Select backlog story (moves it to the top) to work so I can use Portfolio.

  @EALC27538 @EAIV27516 @EAIV27517
  Scenario: Select backlog story (moves it to the top) capability executes
    Given the Portfolio eApp is open
    When capability EALC27538 (Select backlog story (moves it to the top)) is invoked
    Then EAIV27516 (Selected item id) is not empty
    Then EAIV27517 (Selected item kind) is not empty
