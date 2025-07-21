import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["addToCart", "totalPrice"]

  connect() {
    this.totalPrice = 0;
    this.addToCartTargets.forEach(button => {
      button.addEventListener('click', this.toggleCart.bind(this));
    });
  }

  toggleCart(event) {
    const button = event.currentTarget;
    const card = button.closest('.video-type-card');
    const id = card.dataset.id;
    const price = parseFloat(card.dataset.price);
    const hiddenInput = document.getElementById(`video_type_input_${id}`);

    if (hiddenInput.disabled) {
      hiddenInput.disabled = false;
      card.classList.add('border-success', 'shadow');
      button.textContent = "Remove from Cart";
      button.classList.remove('btn-primary');
      button.classList.add('btn-danger');
      this.totalPrice += price;
    } else {
      hiddenInput.disabled = true;
      card.classList.remove('border-success', 'shadow');
      button.textContent = "Add to Cart";
      button.classList.remove('btn-danger');
      button.classList.add('btn-primary');
      this.totalPrice -= price;
    }
    this.totalPriceTarget.textContent = this.totalPrice.toFixed(2);
  }
}
