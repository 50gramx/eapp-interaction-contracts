# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Book Meeting to work so I can use Calendar.

  @EALC62046 @EAIV62040.working_in @EAIV62080 @EAIV62082 @EAIV62081 @EAIV62092 @EAIV62093 @EAIV62086 @EAIV62087 @EAIV62090 @EAIV62095
  Scenario: Book Meeting capability executes
    Given EAIV62040.working_in (EAIV62040.working_in) is set to "test-value"
    And EAIV62080 (Form Meeting Id) is set to "test-value"
    And EAIV62082 (Form Name) is set to "test-value"
    And EAIV62081 (Form Kind) is set to "test-value"
    And EAIV62092 (Form Start Sent) is set to "test-value"
    And EAIV62093 (Form End Sent) is set to "test-value"
    And EAIV62086 (Form Time Zone) is set to "test-value"
    And EAIV62087 (Form Repeats) is set to "test-value"
    And EAIV62090 (Form About) is set to "test-value"
    When capability EALC62046 (Book Meeting) is invoked
    Then EAIV62095 (Book Answer) is not empty
