# auto-derived — do not edit by hand. Re-generated on every contract change.
Feature: Portfolio
  # As a user, I want Book Ceremony In Calendar to work so I can use Portfolio.

  @EALC28620 @EAIV27050.uid @EAIV27613.eamvt28512.id @EAIV27613.eamvt28512.title @EAIV27613.eamvt28512.kind @EAIV27613.eamvt28512.when @EAIV27613.eamvt28512.host @EAIV76348.eamvt28335 @EAIV27050.working_in @EAIV76348 @EAIV28621 @EAIV73205
  Scenario: Book Ceremony In Calendar capability executes
    Given EAIV27050.uid (EAIV27050.uid) is set to "test-value"
    And EAIV27613.eamvt28512.id (EAIV27613.eamvt28512.id) is set to "test-value"
    And EAIV27613.eamvt28512.title (EAIV27613.eamvt28512.title) is set to "test-value"
    And EAIV27613.eamvt28512.kind (EAIV27613.eamvt28512.kind) is set to "test-value"
    And EAIV27613.eamvt28512.when (EAIV27613.eamvt28512.when) is set to "test-value"
    And EAIV27613.eamvt28512.host (EAIV27613.eamvt28512.host) is set to "test-value"
    And EAIV76348.eamvt28335 (EAIV76348.eamvt28335) is set to "test-value"
    And EAIV27050.working_in (EAIV27050.working_in) is set to "test-value"
    When capability EALC28620 (Book Ceremony In Calendar) is invoked
    Then EAIV76348 (Ceremony Zone Answer) is not empty
    Then EAIV28621 (Calendar Booking Answer) is not empty
    Then EAIV73205 (Ceremony Write Answer) is not empty
