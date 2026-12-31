# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Schedule
  # As a user, I want Forget The Space Left to work so I can use Schedule.

  @EALC62041 @EAIV62053 @EAIV62058 @EAIV62063 @EAIV62070 @EAIV62047
  Scenario: Forget The Space Left capability executes
    Given the Schedule eApp is open
    When capability EALC62041 (Forget The Space Left) is invoked
    Then EAIV62053 (My Calendar State) is not empty
    Then EAIV62058 (Company Calendar State) is not empty
    Then EAIV62063 (Needs Your Answer State) is not empty
    Then EAIV62070 (Meeting State) is not empty
    Then EAIV62047 (Day Shown) is not empty
