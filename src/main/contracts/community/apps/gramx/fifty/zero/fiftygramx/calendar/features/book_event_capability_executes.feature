# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Book Event to work so I can use Calendar.

  @EALC62008 @EAIV62007 @EAIV62008 @EAIV62009 @EAIV62010 @EAIV62006
  Scenario: Book Event capability executes
    Given EAIV62007 (Event Title) is set to "test-value"
    And EAIV62008 (Event Kind) is set to "test-value"
    And EAIV62009 (Event Start) is set to "test-value"
    And EAIV62010 (Event End) is set to "test-value"
    When capability EALC62008 (Book Event) is invoked
    Then EAIV62006 (Book Event Answer) is not empty
