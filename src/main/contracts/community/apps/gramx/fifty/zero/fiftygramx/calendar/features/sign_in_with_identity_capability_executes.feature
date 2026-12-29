# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Calendar
  # As a user, I want Sign In With Identity to work so I can use Calendar.

  @EALC62061 @EAIV62113
  Scenario: Sign In With Identity capability executes
    Given the Calendar eApp is open
    When capability EALC62061 (Sign In With Identity) is invoked
    Then EAIV62113 (Sign In Answer) is not empty
