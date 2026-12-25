# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Open Strategic Themes to work so I can use Portfolio.

  @EALC31001 @EAIV73216
  Scenario: Open Strategic Themes capability executes
    Given the Portfolio eApp is open
    When capability EALC31001 (Open Strategic Themes) is invoked
    Then EAIV73216 (Document Approvals Kind) is not empty
