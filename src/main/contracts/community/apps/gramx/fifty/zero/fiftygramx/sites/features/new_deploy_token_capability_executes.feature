# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want New Deploy Token to work so I can use Sites.

  @EALC65019 @EAIV65014 @EAIV65013
  Scenario: New Deploy Token capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    When capability EALC65019 (New Deploy Token) is invoked
    Then EAIV65013 (Site) is not empty
