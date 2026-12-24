Feature: Broken link validation
  As a QA engineer
  I want to check links on public pages regularly
  So that visitors do not encounter dead ends

  Background:
    Given I am checking a public website

  Scenario: All visible links return a successful response
    Given I open the home page
    When I collect every visible link on the page
    And I request each link URL
    Then each response status should be less than 400

  Scenario: A broken link is reported with context
    Given a page contains a link that returns 404
    When the weekly link check runs
    Then the report should include the source page
    And the report should include the broken URL and its status

  Scenario Outline: Key pages have no broken links
    Given I open the "<page>" page
    When I check its visible links
    Then no link should return a 4xx or 5xx status

    Examples:
      | page    |
      | home    |
      | about   |
      | contact |
