# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Save Suppliers and contracts section to work so I can use Portfolio.

  @EALC27405 @EAIV27353 @EAIV27354 @EAIV27355 @EAIV27357 @EAIV27356 @EAIV27050.uid @EAIV27358 @EAIV27352
  Scenario: Save Suppliers and contracts section capability executes
    Given EAIV27353 (Suppliers and contracts Id) is set to "test-value"
    And EAIV27354 (Suppliers and contracts Section Key) is set to "test-value"
    And EAIV27355 (Suppliers and contracts Words) is set to "test-value"
    And EAIV27357 (Suppliers and contracts Label) is set to "test-value"
    And EAIV27356 (Suppliers and contracts Owner) is set to "test-value"
    And EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27358 (Suppliers and contracts Revision) is set to "test-value"
    When capability EALC27405 (Save Suppliers and contracts section) is invoked
    Then EAIV27352 (Suppliers and contracts Saved) is not empty
