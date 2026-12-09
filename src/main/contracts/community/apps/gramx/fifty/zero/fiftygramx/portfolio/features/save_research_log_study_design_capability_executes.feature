# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Research log Study design to work so I can use Portfolio.

  @EALC27371 @EAIV27312 @EAIV27320 @EAIV27321 @EAIV27322 @EAIV27323 @EAIV27324 @EAIV27050.uid @EAIV27317 @EAIV27311
  Scenario: Save Research log Study design capability executes
    Given EAIV27312 (Research log Id) is set to "test-value"
    And EAIV27320 (Research log Study design Method (interview, survey, usability test, experiment or other)) is set to "test-value"
    And EAIV27321 (Research log Study design People (a count)) is set to "test-value"
    And EAIV27322 (Research log Study design Status (planned, in field, synthesising, done or consent missing)) is set to "test-value"
    And EAIV27323 (Research log Study design Outside study (yes or no)) is set to "test-value"
    And EAIV27324 (Research log Study design Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27317 (Research log Revision) is set to "test-value"
    When capability EALC27371 (Save Research log Study design) is invoked
    Then EAIV27311 (Research log Saved) is not empty
