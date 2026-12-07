# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Set Monthly Cap to work so I can use Sites.

  @EALC65013 @EAIV65014 @EAIV65017 @EAIV65013 @EAIV65017
  Scenario: Set Monthly Cap capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    And EAIV65017 (Monthly Cap Text) is set to "hello from scenario test"
    When capability EALC65013 (Set Monthly Cap) is invoked
    Then EAIV65013 (Site) is not empty
    Then EAIV65017 (Monthly Cap Text) is not empty
