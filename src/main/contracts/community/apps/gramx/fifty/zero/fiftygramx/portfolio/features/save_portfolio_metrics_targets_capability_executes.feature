# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Portfolio metrics Targets to work so I can use Portfolio.

  @EALC27512 @EAIV27467 @EAIV27473 @EAIV27474 @EAIV27475 @EAIV27050.uid @EAIV27472 @EAIV27466
  Scenario: Save Portfolio metrics Targets capability executes
    Given EAIV27467 (Portfolio metrics Id) is set to "test-value"
    And EAIV27473 (Portfolio metrics Targets Target velocity (points per sprint)) is set to "test-value"
    And EAIV27474 (Portfolio metrics Targets Target predictability (percent)) is set to "test-value"
    And EAIV27475 (Portfolio metrics Targets Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27472 (Portfolio metrics Revision) is set to "test-value"
    When capability EALC27512 (Save Portfolio metrics Targets) is invoked
    Then EAIV27466 (Portfolio metrics Saved) is not empty
