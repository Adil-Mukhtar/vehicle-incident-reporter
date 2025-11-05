class Driver < ApplicationRecord
  # Associations (like @OneToMany in JPA)
  has_many :incidents, dependent: :destroy
  
  # Validations (like Bean Validation annotations)
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :vehicle_id, presence: true, uniqueness: true, 
            format: { with: /\A[A-Z]{3}-\d{3}\z/, message: "must be in format XXX-000" }
  validates :contact_info, format: { with: URI::MailTo::EMAIL_REGEXP }, 
            allow_blank: true
  
  # Custom methods
  def active_incidents
    incidents.where(status: ['reported', 'acknowledged'])
  end
  
  def critical_incidents
    incidents.where(severity: 'critical')
  end
  
  def display_name
    "#{name} (#{vehicle_id})"
  end
end