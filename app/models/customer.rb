class Customer < ApplicationRecord
  # Validaciones
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :fiscal_number, presence: true, uniqueness: true
  validates :address, presence: true
  validates :phone, length: { maximum: 15 }, allow_blank: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :inactive, -> { where(active: false) }
  scope :search_by_fiscal_number, ->(fiscal_number) { where(fiscal_number: fiscal_number) }
end
