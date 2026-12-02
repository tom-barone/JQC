# AI GENERATED - Tom Barone
# frozen_string_literal: true

require 'capybara'

# Chrome 158 rejects the '*' origin that Capybara passes to Storage.clearDataForOrigin
# when it resets a session, so every system test errors in teardown. Clear the cookies
# of all origins and the storage of the app's origin instead. This does nothing once
# Capybara stops passing '*', see https://github.com/teamcapybara/capybara/issues/2865
module ChromeResetWithoutWildcardOrigin
  private

  def execute_cdp(cmd, params = {})
    return super unless cmd == 'Storage.clearDataForOrigin' && params[:origin] == '*'

    super('Network.clearBrowserCookies')
    super(cmd, params.merge(origin: session.config.app_host || session.server_url))
  end
end
Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeResetWithoutWildcardOrigin)
