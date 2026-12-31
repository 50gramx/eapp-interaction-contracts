# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Send Settings to work so I can use Schedule.

  @EALC62054 @EAIV62109
  Scenario: Send Settings capability executes
    Given the Schedule eApp is open
    When capability EALC62054 (Send Settings) is invoked
    Then EAIV62109 (Save Settings Answer) is not empty
