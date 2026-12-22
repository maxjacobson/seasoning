import "@hotwired/turbo-rails";
import "./textarea-form-submission";
import "./install-prompt";
import "./auto-submit";

if ("serviceWorker" in navigator) {
  navigator.serviceWorker.register("/service-worker.js");
}
