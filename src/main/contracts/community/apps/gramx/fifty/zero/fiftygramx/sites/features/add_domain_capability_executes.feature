# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Add Domain to work so I can use Sites.

  @EALC65014 @EAIV65014 @EAIV65015 @EAIV65013 @EAIV65015
  Scenario: Add Domain capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    And EAIV65015 (Domain Text) is set to "hello from scenario test"
    When capability EALC65014 (Add Domain) is invoked
    Then EAIV65013 (Site) is not empty
    Then EAIV65015 (Domain Text) is not empty
