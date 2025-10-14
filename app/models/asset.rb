class Asset < ApplicationRecord
  has_many :automation_recommendations, dependent: :destroy
  
  validates :name, presence: true
  validates :category, presence: true
end
