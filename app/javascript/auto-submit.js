document.addEventListener("change", (event) => {
  const field = event.target;
  if (field.dataset?.autoSubmit === undefined) {
    return;
  }

  field.form?.requestSubmit();
});
