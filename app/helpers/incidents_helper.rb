module IncidentsHelper
  def incident_card_classes(incident)
    base_classes = "bg-white rounded-lg shadow-md p-4 border-l-4 hover:shadow-lg transition-shadow"
    
    border_color = case incident.severity
    when 'critical' then 'border-red-500'
    when 'high' then 'border-orange-500'
    when 'medium' then 'border-yellow-500'
    when 'low' then 'border-green-500'
    else 'border-gray-500'
    end
    
    "#{base_classes} #{border_color}"
  end
  
  def can_show_acknowledge_button?(incident)
    incident.can_acknowledge?
  end
  
  def can_show_resolve_button?(incident)
    incident.can_resolve?
  end
  
  def incident_location_link(incident)
    "https://www.google.com/maps?q=#{incident.location_lat},#{incident.location_lng}"
  end
end