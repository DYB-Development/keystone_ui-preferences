# frozen_string_literal: true

require "test_helper"

class NavigationOrderPartialTest < ActionView::TestCase
  include KeystoneUiHelper

  def setup
    KeystoneUi.configuration.navigation_group("Sales") do |group|
      group.tab :orders, label: "Orders", href: "/orders", permitted: ->(_view) { true }
      group.tab :quotes, label: "Quotes", href: "/quotes", permitted: ->(_view) { true }
    end
    KeystoneUi.configuration.navigation_group("Admin") do |group|
      group.tab :users, label: "Users", href: "/users", permitted: ->(_view) { true }
    end
  end

  def teardown
    KeystoneUi.configuration.navigation_groups.clear
    KeystoneUi::Preferences::ComponentPreference.delete_all
  end

  def person
    @person ||= User.create!(name: "Rep")
  end

  def render_section(account: nil)
    render partial: "keystone_ui/preferences/settings/navigation_order", locals: { person: person, account: account, submit_url: "/settings/navigation_order" }
  end

  def account_setting_navigation
    Account.create!(name: "Acme").tap do |account|
      KeystoneUi::Preferences::ComponentPreference.create!(owner: account, component_key: "navigation", members_choose: false)
    end
  end

  def listed
    css_select("[data-navigation-group]").map do |group|
      [ group.at_css("[data-group-label]").text.strip, group.css("[data-navigation-tab]").map { |tab| tab.at_css("[data-tab-label]").text.strip } ]
    end
  end

  def group_moves(direction)
    css_select("[data-navigation-group]").to_h do |group|
      order = group.at_css("form[data-group-move=#{direction}] input[name=order]")
      [ group["data-navigation-group"], order && JSON.parse(order["value"]) ]
    end
  end

  def tab_moves(direction)
    css_select("[data-navigation-tab]").to_h do |tab|
      order = tab.at_css("form[data-tab-move=#{direction}] input[name=order]")
      [ tab["data-navigation-tab"], order && JSON.parse(order["value"]) ]
    end
  end

  test "the tab order section lists each group with its tabs in the declared order when nothing is saved" do
    render_section

    assert_equal [ [ "Sales", [ "Orders", "Quotes" ] ], [ "Admin", [ "Users" ] ] ], listed
  end

  test "a tab declared outside any group is listed as one row among the groups with no tab rows inside it" do
    KeystoneUi.configuration.navigation_tab :console, label: "Console", href: "/console", permitted: ->(_view) { true }

    render_section

    assert_equal [ [ "Sales", [ "Orders", "Quotes" ] ], [ "Admin", [ "Users" ] ], [ "Console", [] ] ], listed
  end

  test "a tab declared outside any group has an Up button that saves the order with it moved above the group before it and named by its label alone" do
    KeystoneUi.configuration.navigation_tab :console, label: "Console", href: "/console", permitted: ->(_view) { true }

    render_section

    assert_equal [ { "group" => "Sales", "tabs" => [ "orders", "quotes" ] }, { "group" => "Console" }, { "group" => "Admin", "tabs" => [ "users" ] } ], group_moves("up")["Console"]
  end

  test "a tab declared outside any group has a Down button that saves the order with it moved below the group after it" do
    KeystoneUi.configuration.navigation_tab :console, label: "Console", href: "/console", permitted: ->(_view) { true }
    KeystoneUi::Preferences::ComponentPreference.create!(owner: person, component_key: "navigation", value: { "order" => [ { "group" => "Console" } ] })

    render_section

    assert_equal [ { "group" => "Sales", "tabs" => [ "orders", "quotes" ] }, { "group" => "Console" }, { "group" => "Admin", "tabs" => [ "users" ] } ], group_moves("down")["Console"]
  end

  test "the tab order section leaves out a tab the person may not see" do
    KeystoneUi.configuration.navigation_groups.first.tab :refunds, label: "Refunds", href: "/refunds", permitted: ->(_view) { false }

    render_section

    assert_equal [ [ "Sales", [ "Orders", "Quotes" ] ], [ "Admin", [ "Users" ] ] ], listed
  end

  test "the tab order section leaves out a group with no tab the person may see" do
    KeystoneUi.configuration.navigation_group("Billing") do |group|
      group.tab :invoices, label: "Invoices", href: "/invoices", permitted: ->(_view) { false }
    end

    render_section

    assert_equal [ "Sales", "Admin" ], listed.map(&:first)
  end

  test "the tab order section lists the groups and tabs in the order the person saved" do
    KeystoneUi::Preferences::ComponentPreference.create!(owner: person, component_key: "navigation", value: { "order" => [ { "group" => "Admin" }, { "group" => "Sales", "tabs" => [ "quotes", "orders" ] } ] })

    render_section

    assert_equal [ [ "Admin", [ "Users" ] ], [ "Sales", [ "Quotes", "Orders" ] ] ], listed
  end

  test "every group but the first has an Up button that saves the order with that group moved above the one before it" do
    render_section

    assert_equal({ "Sales" => nil, "Admin" => [ { "group" => "Admin", "tabs" => [ "users" ] }, { "group" => "Sales", "tabs" => [ "orders", "quotes" ] } ] }, group_moves("up"))
  end

  test "every group but the last has a Down button that saves the order with that group moved below the one after it" do
    render_section

    assert_equal({ "Sales" => [ { "group" => "Admin", "tabs" => [ "users" ] }, { "group" => "Sales", "tabs" => [ "orders", "quotes" ] } ], "Admin" => nil }, group_moves("down"))
  end

  test "every tab but the first in its group has an Up button that saves the order with that tab moved above the one before it" do
    render_section

    assert_equal({ "orders" => nil, "quotes" => [ { "group" => "Sales", "tabs" => [ "quotes", "orders" ] }, { "group" => "Admin", "tabs" => [ "users" ] } ], "users" => nil }, tab_moves("up"))
  end

  test "every tab but the last in its group has a Down button that saves the order with that tab moved below the one after it" do
    render_section

    assert_equal({ "orders" => [ { "group" => "Sales", "tabs" => [ "quotes", "orders" ] }, { "group" => "Admin", "tabs" => [ "users" ] } ], "quotes" => nil, "users" => nil }, tab_moves("down"))
  end

  test "a tab declared to stay first in its group has no Down button" do
    KeystoneUi.configuration.navigation_group("Help") do |group|
      group.tab :overview, label: "Overview", href: "/help", permitted: ->(_view) { true }, stays_first: true
      group.tab :guides, label: "Guides", href: "/guides", permitted: ->(_view) { true }
    end

    render_section

    assert_nil tab_moves("down")["overview"]
  end

  test "the tab after one declared to stay first has no Up button" do
    KeystoneUi.configuration.navigation_group("Help") do |group|
      group.tab :overview, label: "Overview", href: "/help", permitted: ->(_view) { true }, stays_first: true
      group.tab :guides, label: "Guides", href: "/guides", permitted: ->(_view) { true }
    end

    render_section

    assert_nil tab_moves("up")["guides"]
  end

  test "the tab order section has a Reset button that asks to go back to the declared order" do
    render_section

    assert_equal [ "1" ], css_select("form:has(button) input[name=reset]").map { |field| field["value"] }
  end

  test "each group and tab row puts its Up and Down buttons under its name at phone width" do
    render_section

    assert_equal 5, css_select(".grid.grid-cols-1:has(> [data-group-label]), .grid.grid-cols-1:has(> [data-tab-label])").size
  end

  test "the tab order section moves groups and tabs without any script the web view has to run or anything to drag" do
    render_section

    assert_empty css_select("[data-controller], [draggable]")
  end

  test "the tab order section says the account sets the navigation when members may not choose their own" do
    render_section(account: account_setting_navigation)

    assert_includes rendered, "Your account sets the navigation for everyone."
  end

  test "the tab order section offers no save when the account sets the navigation" do
    render_section(account: account_setting_navigation)

    assert_empty css_select("form")
  end

  test "the tab order section offers its save when the account lets members choose their own navigation" do
    account = Account.create!(name: "Acme")
    KeystoneUi::Preferences::ComponentPreference.create!(owner: account, component_key: "navigation", members_choose: true)

    render_section(account: account)

    assert_not_empty css_select("form button[type=submit]")
  end
end
