# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Personas Profile to work so I can use Portfolio.

  @EALC27299 @EAIV27258 @EAIV27266 @EAIV27267 @EAIV27268 @EAIV27269 @EAIV27050.uid @EAIV27263 @EAIV27257
  Scenario: Save Personas Profile capability executes
    Given EAIV27258 (Personas Id) is set to "epn.concierge.v1"
    And EAIV27266 (Personas Profile Role) is set to "epn.concierge.v1"
    And EAIV27267 (Personas Profile Product) is set to "epn.concierge.v1"
    And EAIV27268 (Personas Profile Share of users) is set to "epn.concierge.v1"
    And EAIV27269 (Personas Profile Owner) is set to "epn.concierge.v1"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27263 (Personas Revision) is set to "epn.concierge.v1"
    When capability EALC27299 (Save Personas Profile) is invoked
    Then EAIV27257 (Personas Saved) is not empty
