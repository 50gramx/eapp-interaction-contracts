# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Solution Context Section to work so I can use Portfolio.

  @EALC27248 @EAIV27198 @EAIV27208 @EAIV27209 @EAIV27211 @EAIV27210 @EAIV27050.uid @EAIV27212 @EAIV27207
  Scenario: Save Solution Context Section capability executes
    Given EAIV27198 (Solution Id) is set to "test-value"
    And EAIV27208 (Solution Context Section Key) is set to "hello from scenario test"
    And EAIV27209 (Solution Context Words) is set to "hello from scenario test"
    And EAIV27211 (Solution Context Label) is set to "hello from scenario test"
    And EAIV27210 (Solution Context Owner) is set to "hello from scenario test"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27212 (Solution Context Revision) is set to "hello from scenario test"
    When capability EALC27248 (Save Solution Context Section) is invoked
    Then EAIV27207 (Solution Context Saved) is not empty
