# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Suppliers and contracts Contract to work so I can use Portfolio.

  @EALC27406 @EAIV27353 @EAIV27361 @EAIV27362 @EAIV27363 @EAIV27364 @EAIV27365 @EAIV27050.uid @EAIV27358 @EAIV27352
  Scenario: Save Suppliers and contracts Contract capability executes
    Given EAIV27353 (Suppliers and contracts Id) is set to "test-value"
    And EAIV27361 (Suppliers and contracts Contract Contract type) is set to "test-value"
    And EAIV27362 (Suppliers and contracts Contract Term starts) is set to "test-value"
    And EAIV27363 (Suppliers and contracts Contract Term ends) is set to "test-value"
    And EAIV27364 (Suppliers and contracts Contract Renewal decision (renew, change or end)) is set to "test-value"
    And EAIV27365 (Suppliers and contracts Contract Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27358 (Suppliers and contracts Revision) is set to "test-value"
    When capability EALC27406 (Save Suppliers and contracts Contract) is invoked
    Then EAIV27352 (Suppliers and contracts Saved) is not empty
