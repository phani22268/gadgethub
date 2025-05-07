class PaymentsController < ApplicationController
  before_action :set_cart

  def new
    @cart = current_cart # Assuming you have current_cart helper
  end

  def create
    # Ensure the cart exists
    if @cart.nil? || @cart.cart_items.empty?
      flash[:alert] = "Your cart is empty."
      redirect_to root_path and return
    end

    # Set the total price from the cart
    total_price_in_cents = @cart.total_price * 100 # Converting to cents
    
    # Simulate payment processing
    if simulate_payment_success?
      # If payment is successful, redirect to the thank you page
      redirect_to thank_you_payments_path, notice: "Payment successful!"
    else
      # If payment fails, show error message
      flash[:alert] = "Payment failed. Please try again."
      redirect_to new_payment_path
    end
  end

  def thank_you
    # Clear cart after successful payment
    @cart = current_cart # Optionally clear the cart after payment
    reset_cart
  end

  private

  def set_cart
    @cart = current_cart # Define how you get the cart, could be from session, database, etc.
  end

  def simulate_payment_success?
    # Simulate a payment success or failure, for testing purposes
    rand(2) == 1 # Randomly returns true (success) or false (failure)
  end

  def reset_cart
    session[:cart_id] = nil
    # Optionally, you can add code to remove the cart from the database if it's saved there.
  end
end
