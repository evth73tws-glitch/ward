class Item < ApplicationRecord
    belongs_to :user
    has_many :likes, dependent: :destroy
    has_many :liked_users, through: :likes, source: :user
    has_many :comments, dependent: :destroy
    has_one_attached :image
    has_many :item_tag_relations, dependent: :destroy
    has_many :tags, through: :item_tag_relations, dependent: :destroy
end
