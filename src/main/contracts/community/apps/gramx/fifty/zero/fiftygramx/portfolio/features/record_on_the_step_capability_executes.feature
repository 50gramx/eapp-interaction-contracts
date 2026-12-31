# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Record on the step to work so I can use Portfolio.

  @EALC79036 @EAIV27050.uid @EAIV79014 @EAIV79034 @EAIV79029 @EAIV79030 @EAIV79031 @EAIV79006.eamvt79128.eamvt79103 @EAIV79007
  Scenario: Record on the step capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV79014 (Open Run Id) is set to "test-value"
    And EAIV79034 (Run Step Action) is set to "test-value"
    And EAIV79029 (Run Step Note) is set to "test-value"
    And EAIV79030 (Run Waits On) is set to "test-value"
    And EAIV79031 (Run Waits Name) is set to "test-value"
    And EAIV79006.eamvt79128.eamvt79103 (EAIV79006.eamvt79128.eamvt79103) is set to "test-value"
    When capability EALC79036 (Record on the step) is invoked
    Then EAIV79007 (How We Work Action Answer) is not empty
