// app/javascript/application.js
//= require_tree .
import "@hotwired/turbo-rails"
import "controllers"

// Add Stimulus if needed
import { Application } from "@hotwired/stimulus"
const application = Application.start()
window.Stimulus = application

// Import your custom JavaScript files
import "./custom"