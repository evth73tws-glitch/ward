class User < ApplicationRecord

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :items, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :liked_items, through: :likes, source: :item
  validates :profile, length: { maximum: 200 } 
  validates :name, presence: true
    has_one_attached :image 
  
  
  def already_liked?(item)
    self.likes.exists?(item_id: item.id)
  end
end
