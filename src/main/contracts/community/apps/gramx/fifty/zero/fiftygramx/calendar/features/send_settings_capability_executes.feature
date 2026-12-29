# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Send Settings to work so I can use Calendar.

  @EALC62054 @EAIV62109
  Scenario: Send Settings capability executes
    Given the Calendar eApp is open
    When capability EALC62054 (Send Settings) is invoked
    Then EAIV62109 (Save Settings Answer) is not empty
