# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Vision and goals to work so I can use Portfolio.

  @EALC27340 @EAIV27301
  Scenario: Pick Roadmap section Vision and goals capability executes
    Given the Portfolio eApp is open
    When capability EALC27340 (Pick Roadmap section Vision and goals) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
