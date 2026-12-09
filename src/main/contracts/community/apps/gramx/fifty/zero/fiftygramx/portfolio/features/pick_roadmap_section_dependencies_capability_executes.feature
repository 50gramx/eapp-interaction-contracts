# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Pick Roadmap section Dependencies to work so I can use Portfolio.

  @EALC27344 @EAIV27301
  Scenario: Pick Roadmap section Dependencies capability executes
    Given the Portfolio eApp is open
    When capability EALC27344 (Pick Roadmap section Dependencies) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
