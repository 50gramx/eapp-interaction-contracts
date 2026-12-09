# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Personas section to work so I can use Portfolio.

  @EALC27298 @EAIV27258 @EAIV27259 @EAIV27260 @EAIV27262 @EAIV27261 @EAIV27050.uid @EAIV27263 @EAIV27257
  Scenario: Save Personas section capability executes
    Given EAIV27258 (Personas Id) is set to "epn.concierge.v1"
    And EAIV27259 (Personas Section Key) is set to "epn.concierge.v1"
    And EAIV27260 (Personas Words) is set to "epn.concierge.v1"
    And EAIV27262 (Personas Label) is set to "epn.concierge.v1"
    And EAIV27261 (Personas Owner) is set to "epn.concierge.v1"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27263 (Personas Revision) is set to "epn.concierge.v1"
    When capability EALC27298 (Save Personas section) is invoked
    Then EAIV27257 (Personas Saved) is not empty
