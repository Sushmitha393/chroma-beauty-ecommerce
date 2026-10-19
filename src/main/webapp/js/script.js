document.addEventListener("DOMContentLoaded", function () {
  const menuToggle = document.getElementById("menuToggle");
  const mainNav = document.getElementById("mainNav");
  const cartCount = document.getElementById("cartCount");
  const wishlistCount = document.getElementById("wishlistCount");
  const toast = document.getElementById("toast");
  let toastTimer;

  function read(key) {
    try {
      const result = JSON.parse(localStorage.getItem(key));
      return result;
    } catch (error) {
      return null;
    }
  }

  function save(key, value) {
    try {
      localStorage.setItem(key, JSON.stringify(value));
      return true;
    } catch (error) {
      notify("Your browser could not save this change.");
      return false;
    }
  }

  function notify(message) {
    if (!toast) return;
    toast.textContent = message;
    toast.classList.add("show");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toast.classList.remove("show"), 2500);
  }

  if (menuToggle && mainNav) {
    menuToggle.addEventListener("click", function () {
      const open = mainNav.classList.toggle("open");
      menuToggle.setAttribute("aria-expanded", String(open));
      menuToggle.setAttribute("aria-label", open ? "Close navigation" : "Open navigation");
    });

    mainNav.querySelectorAll("a").forEach(link => {
      link.addEventListener("click", () => {
        mainNav.classList.remove("open");
        menuToggle.setAttribute("aria-expanded", "false");
        menuToggle.setAttribute("aria-label", "Open navigation");
      });
    });

    document.addEventListener("keydown", event => {
      if (event.key === "Escape") {
        mainNav.classList.remove("open");
        menuToggle.setAttribute("aria-expanded", "false");
        menuToggle.setAttribute("aria-label", "Open navigation");
      }
    });
  }

  function cartItems() {
    const value = read("chromaCart");
    return Array.isArray(value) ? value : [];
  }

  function updateCart() {
    if (!cartCount) return;
    const count = cartItems().reduce((sum, item) => sum + Math.max(0, Number(item.quantity) || 0), 0);
    cartCount.textContent = count;
    cartCount.setAttribute("aria-label", count + " items in cart");
  }

  document.querySelectorAll(".add-cart").forEach(button => {
    button.addEventListener("click", function () {
      const { id, name } = button.dataset;
      const price = Number(button.dataset.price);

      if (!id || !name || !Number.isFinite(price) || price < 0) {
        notify("This product could not be added.");
        return;
      }

      const items = cartItems();
      const found = items.find(item => String(item.id) === String(id));
      if (found) {
        found.quantity = (Number(found.quantity) || 0) + 1;
      } else {
        items.push({ id: String(id), name, price, quantity: 1 });
      }

      if (save("chromaCart", items)) {
        updateCart();
        notify(name + " added to your bag ♡");
        const previous = button.innerHTML;
        button.innerHTML = "Added ✓";
        setTimeout(() => button.innerHTML = previous, 1000);
      }
    });
  });

  function wishlistItems() {
    const value = read("chromaWishlist");
    return Array.isArray(value) ? value.map(String) : [];
  }

  function updateWishlist() {
    const items = wishlistItems();
    if (wishlistCount) wishlistCount.textContent = items.length;

    document.querySelectorAll(".wishlist-btn").forEach(button => {
      const saved = items.includes(String(button.dataset.wishlist));
      button.classList.toggle("is-saved", saved);
      button.textContent = saved ? "♥" : "♡";
      button.setAttribute("aria-pressed", String(saved));
    });
  }

  document.querySelectorAll(".wishlist-btn").forEach(button => {
    button.addEventListener("click", function () {
      const id = String(button.dataset.wishlist);
      const items = wishlistItems();
      const index = items.indexOf(id);

      if (index >= 0) {
        items.splice(index, 1);
        if (save("chromaWishlist", items)) notify("Removed from your wishlist.");
      } else {
        items.push(id);
        if (save("chromaWishlist", items)) notify("Saved to your wishlist ♡");
      }
      updateWishlist();
    });
  });

  const newsletterForm = document.getElementById("newsletterForm");
  const newsletterEmail = document.getElementById("newsletterEmail");
  const newsletterMessage = document.getElementById("newsletterMessage");

  if (newsletterForm && newsletterEmail && newsletterMessage) {
    newsletterForm.addEventListener("submit", function (event) {
      event.preventDefault();
      if (!newsletterEmail.checkValidity()) {
        newsletterEmail.reportValidity();
        return;
      }
      newsletterMessage.textContent = "Thank you! This demo form is working.";
      newsletterForm.reset();
    });
  }

  const year = document.getElementById("year");
  if (year) year.textContent = new Date().getFullYear();

  updateCart();
  updateWishlist();
});
