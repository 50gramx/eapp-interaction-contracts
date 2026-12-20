# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Sites
  # As a user, I want Resume Site to work so I can use Sites.

  @EALC65018 @EAIV65014 @EAIV65013
  Scenario: Resume Site capability executes
    Given EAIV65014 (Selected Site) is set to "test-value"
    When capability EALC65018 (Resume Site) is invoked
    Then EAIV65013 (Site) is not empty
