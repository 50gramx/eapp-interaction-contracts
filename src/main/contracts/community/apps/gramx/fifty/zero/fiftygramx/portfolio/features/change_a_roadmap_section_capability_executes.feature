# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Change A Roadmap Section to work so I can use Portfolio.

  @EALC74005 @EAIV27301 @EAIV74009 @EAIV27302 @EAIV27303 @EAIV27304
  Scenario: Change A Roadmap Section capability executes
    Given the Portfolio eApp is open
    When capability EALC74005 (Change A Roadmap Section) is invoked
    Then EAIV27301 (Roadmap Section Key) is not empty
    Then EAIV74009 (Roadmap Section Title) is not empty
    Then EAIV27302 (Roadmap Words) is not empty
    Then EAIV27303 (Roadmap Owner) is not empty
    Then EAIV27304 (Roadmap Label) is not empty
