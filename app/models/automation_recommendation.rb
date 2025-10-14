class AutomationRecommendation < ApplicationRecord
  belongs_to :asset
  
  validates :automation_type, presence: true
  validates :title, presence: true
  validates :description, presence: true
  
  enum :automation_type, {
    usage_based: 'usage_based',
    condition_based: 'condition_based',
    predictive: 'predictive',
    time_based: 'time_based'
  }
end
