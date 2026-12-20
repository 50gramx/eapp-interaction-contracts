# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Themes to work so I can use Portfolio.

  @EALC27341 @EAIV27301
  Scenario: Pick Roadmap section Themes capability executes
    Given the Portfolio eApp is open
    When capability EALC27341 (Pick Roadmap section Themes) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
