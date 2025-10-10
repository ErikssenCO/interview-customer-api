class CustomersController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :set_customer, only: [ :show ]

  # GET /customers or /customers.json
  def index
    @customers = Customer.all
    render json: @customers
  end

  # GET /customers/1 or /customers/1.json
  def show
    render json: @customer
  end

  # POST /customers or /customers.json
  def create
    @customer = Customer.new(customer_params)

    if @customer.save
      render json: {
        success: true,
        message: I18n.t("customers.create.success", default: "Cliente creado exitosamente"),
        data: @customer
      }, status: :created
    else
      render json: {
        success: false,
        errors: @customer.errors.full_messages
      }, status: :unprocessable_entity
    end

  rescue StandardError => error
    render json: {
      success: false,
      message: I18n.t("customers.create.error", default: "Error al crear el cliente"),
      error: error.message
    }, status: :unprocessable_entity
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_customer
      @customer = Customer.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def customer_params
      params.permit(:name, :email, :fiscal_number, :address, :phone)
    end
end
