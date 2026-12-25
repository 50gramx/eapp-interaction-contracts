# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Share Scope Roadmap to work so I can use Portfolio.

  @EALC27600 @EAIV27502 @EAIV73237
  Scenario: Share Scope Roadmap capability executes
    Given the Portfolio eApp is open
    When capability EALC27600 (Share Scope Roadmap) is invoked
    Then EAIV27502 (Share Page Scope) is not empty
    Then EAIV73237 (Share Choices) is not empty
