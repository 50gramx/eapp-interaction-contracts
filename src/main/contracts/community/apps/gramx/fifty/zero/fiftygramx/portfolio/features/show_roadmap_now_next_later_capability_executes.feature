# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Show Roadmap Now Next Later to work so I can use Portfolio.

  @EALC74002 @EAIV74001
  Scenario: Show Roadmap Now Next Later capability executes
    Given the Portfolio eApp is open
    When capability EALC74002 (Show Roadmap Now Next Later) is invoked
    Then EAIV74001 (Roadmap View) is not empty
