# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Milestones to work so I can use Portfolio.

  @EALC27343 @EAIV27301
  Scenario: Pick Roadmap section Milestones capability executes
    Given the Portfolio eApp is open
    When capability EALC27343 (Pick Roadmap section Milestones) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
