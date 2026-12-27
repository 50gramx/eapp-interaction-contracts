# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Roadmap Epic to work so I can use Portfolio.

  @EALC74004 @EAIV73263
  Scenario: Open Roadmap Epic capability executes
    Given the Portfolio eApp is open
    When capability EALC74004 (Open Roadmap Epic) is invoked
    Then EAIV73263 (Item Tab) is not empty
