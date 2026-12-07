# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Accept Picked Proposal to work so I can use Portfolio.

  @EALC27088 @EAIV27077.p_story @EAIV27077.p_kind @EAIV27077.p_owner @EAIV27050.uid @EAIV27072 @EAIV27074
  Scenario: Accept Picked Proposal capability executes
    Given EAIV27077.p_story (EAIV27077.p_story) is set to "test-value"
    And EAIV27077.p_kind (EAIV27077.p_kind) is set to "test-value"
    And EAIV27077.p_owner (EAIV27077.p_owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    When capability EALC27088 (Accept Picked Proposal) is invoked
    Then EAIV27072 (Re-plan Answer) is not empty
    Then EAIV27074 (Proposals) is not empty
