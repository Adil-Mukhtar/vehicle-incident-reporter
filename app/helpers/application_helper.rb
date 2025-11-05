module ApplicationHelper
  def severity_badge(severity)
    classes = case severity
    when 'critical'
      'bg-red-100 text-red-800 border border-red-200'
    when 'high'
      'bg-orange-100 text-orange-800 border border-orange-200'
    when 'medium'
      'bg-yellow-100 text-yellow-800 border border-yellow-200'
    when 'low'
      'bg-green-100 text-green-800 border border-green-200'
    else
      'bg-gray-100 text-gray-800 border border-gray-200'
    end
    
    content_tag(:span, severity.capitalize, class: "px-2 py-1 rounded text-xs font-semibold #{classes}")
  end
  
  def status_badge(status)
    classes = case status
    when 'reported'
      'bg-blue-100 text-blue-800'
    when 'acknowledged'
      'bg-purple-100 text-purple-800'
    when 'resolved'
      'bg-gray-100 text-gray-800'
    else
      'bg-gray-100 text-gray-800'
    end
    
    content_tag(:span, status.capitalize, class: "px-2 py-1 rounded text-xs font-semibold #{classes}")
  end
  
  def incident_type_icon(type)
    icons = {
      'accident' => '🚗',
      'breakdown' => '🔧',
      'hazard' => '⚠️',
      'maintenance' => '🛠️',
      'other' => '📋'
    }
    
    icons[type] || '📋'
  end
  
  def time_ago_in_words_short(time)
    return 'just now' if time > 1.minute.ago
    return "#{((Time.now - time) / 60).round}m ago" if time > 1.hour.ago
    return "#{((Time.now - time) / 3600).round}h ago" if time > 1.day.ago
    return "#{((Time.now - time) / 86400).round}d ago"
  end
end