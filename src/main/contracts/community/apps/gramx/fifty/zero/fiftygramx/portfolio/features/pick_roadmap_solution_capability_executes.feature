# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap Solution to work so I can use Portfolio.

  @EALC27338 @EAIV27300
  Scenario: Pick Roadmap Solution capability executes
    Given the Portfolio eApp is open
    When capability EALC27338 (Pick Roadmap Solution) is invoked
    Then EAIV27300 (Roadmap Id) is not empty
