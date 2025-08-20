class Todo < ApplicationRecord
  belongs_to :user
  
  validates :title, presence: true, length: { minimum: 1, maximum: 100 }
  validates :description, length: { maximum: 500 }
  
  scope :completed, -> { where(completed: true) }
  scope :pending, -> { where(completed: false) }
  
  after_initialize :set_defaults, if: :new_record?
  
  private
  
  def set_defaults
    self.completed ||= false
  end
end
