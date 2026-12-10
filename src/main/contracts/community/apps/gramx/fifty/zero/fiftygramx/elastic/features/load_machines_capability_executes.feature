# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Elastic
  # As a user, I want Load Machines to work so I can use Elastic.

  @EALC72003 @EAIV72002
  Scenario: Load Machines capability executes
    Given the Elastic eApp is open
    When capability EALC72003 (Load Machines) is invoked
    Then EAIV72002 (Machines Answer) is not empty
