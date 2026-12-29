# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Open Book to work so I can use Calendar.

  @EALC62042 @EAIV62081 @EAIV62087
  Scenario: Open Book capability executes
    Given the Calendar eApp is open
    When capability EALC62042 (Open Book) is invoked
    Then EAIV62081 (Form Kind) is not empty
    Then EAIV62087 (Form Repeats) is not empty
