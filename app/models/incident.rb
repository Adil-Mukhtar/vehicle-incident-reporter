class Incident < ApplicationRecord
  # Association (like @ManyToOne in JPA)
  belongs_to :driver
  
  # Constants for allowed values (like Java enums)
  INCIDENT_TYPES = %w[accident breakdown hazard maintenance other].freeze
  SEVERITIES = %w[critical high medium low].freeze
  STATUSES = %w[reported acknowledged resolved].freeze
  
  # Validations
  validates :incident_type, presence: true, inclusion: { in: INCIDENT_TYPES }
  validates :severity, presence: true, inclusion: { in: SEVERITIES }
  validates :status, presence: true, inclusion: { in: STATUSES }
  validates :description, presence: true, length: { minimum: 10, maximum: 1000 }
  validates :location_lat, presence: true, 
            numericality: { greater_than_or_equal_to: -90, less_than_or_equal_to: 90 }
  validates :location_lng, presence: true, 
            numericality: { greater_than_or_equal_to: -180, less_than_or_equal_to: 180 }
  
  # Scopes (like named queries in JPA: @NamedQuery)
  scope :by_severity, ->(severity) { where(severity: severity) }
  scope :by_status, ->(status) { where(status: status) }
  scope :recent, -> { order(created_at: :desc) }
  scope :last_24_hours, -> { where('created_at >= ?', 24.hours.ago) }
  scope :critical, -> { where(severity: 'critical') }
  scope :active, -> { where(status: ['reported', 'acknowledged']) }
  
  # Callbacks (like @PrePersist, @PostPersist in JPA)
  before_validation :set_defaults
  after_create_commit :broadcast_new_incident
  after_update_commit :broadcast_incident_update
  
  # Helper methods
  def severity_color
    case severity
    when 'critical' then 'red'
    when 'high' then 'orange'
    when 'medium' then 'yellow'
    when 'low' then 'green'
    end
  end
  
  def severity_badge_class
    case severity
    when 'critical' then 'bg-red-100 text-red-800 border-red-200'
    when 'high' then 'bg-orange-100 text-orange-800 border-orange-200'
    when 'medium' then 'bg-yellow-100 text-yellow-800 border-yellow-200'
    when 'low' then 'bg-green-100 text-green-800 border-green-200'
    end
  end
  
  def status_badge_class
    case status
    when 'reported' then 'bg-blue-100 text-blue-800'
    when 'acknowledged' then 'bg-purple-100 text-purple-800'
    when 'resolved' then 'bg-gray-100 text-gray-800'
    end
  end
  
  def can_acknowledge?
    status == 'reported'
  end
  
  def can_resolve?
    status == 'acknowledged'
  end
  
  def acknowledge!
    update(status: 'acknowledged') if can_acknowledge?
  end
  
  def resolve!
    update(status: 'resolved') if can_resolve?
  end
  
  def coordinates
    [location_lat, location_lng]
  end
  
  private
  
  def set_defaults
    self.status ||= 'reported'
    self.severity ||= 'medium'
  end
  
  def broadcast_new_incident
    # We'll implement ActionCable broadcasting later when we create views
    # For now, just a placeholder
    Rails.logger.info "New incident created: #{id}"
  end

  def broadcast_incident_update
    # We'll implement ActionCable broadcasting later when we create views
    # For now, just a placeholder
    Rails.logger.info "Incident updated: #{id}"
  end
end