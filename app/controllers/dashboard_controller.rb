class DashboardController < ApplicationController
  def index
    # Get statistics for the dashboard
    @total_incidents = Incident.count
    @active_incidents = Incident.active.count
    @critical_incidents = Incident.critical.count
    @last_24_hours_count = Incident.last_24_hours.count
    
    # Get recent incidents for the feed
    @recent_incidents = Incident.includes(:driver)
                                 .recent
                                 .limit(10)
    
    # Get incidents by severity for charts
    @incidents_by_severity = {
      critical: Incident.where(severity: 'critical').count,
      high: Incident.where(severity: 'high').count,
      medium: Incident.where(severity: 'medium').count,
      low: Incident.where(severity: 'low').count
    }
    
    # Get incidents by status
    @incidents_by_status = {
      reported: Incident.where(status: 'reported').count,
      acknowledged: Incident.where(status: 'acknowledged').count,
      resolved: Incident.where(status: 'resolved').count
    }
    
    # Get all incidents for the map
    @map_incidents = Incident.includes(:driver).all
  end
end