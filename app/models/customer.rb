class Customer < ApplicationRecord
  # Validaciones
  validates :name,
            presence: true,
            format: {
              with: /\A[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s]+\z/,
              message: "Ingresa un nombre válido"
            }

  validates :email,
            presence: true,
            uniqueness: true,
            format: {
              with: URI::MailTo::EMAIL_REGEXP,
              message: "Ingrese un correo electrónico válido"
            }

  validates :fiscal_number,
            presence: true,
            uniqueness: true,
            format: {
              with: /\A\d{7,11}\z/,
              message: "Ingrese una identificación válida" }

  validates :address, presence: true

  validates :phone,
            allow_blank: true,
            uniqueness: true,
            format: {
              with: /\A\d{7,10}\z/,
              message: "Ingrese un teléfono válido"
            }

  # Scopes
  scope :search_by_fiscal_number, ->(fiscal_number) { where(fiscal_number: fiscal_number) }
end
