# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Filter assignee agent to work so I can use Portfolio.

  @EALC27591 @EAIV27513
  Scenario: Filter assignee agent capability executes
    Given the Portfolio eApp is open
    When capability EALC27591 (Filter assignee agent) is invoked
    Then EAIV27513 (Search query) is not empty
