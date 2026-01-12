class Blog < ApplicationRecord
  belongs_to :user
  belongs_to :organization

  validates :title, presence: true
  validates :content, presence: true
end
