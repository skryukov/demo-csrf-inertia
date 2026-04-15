# frozen_string_literal: true

class DashboardController < InertiaController
  def index
    fresh_when etag: ["dashboard-v1", Current.user.id]
  end
end

