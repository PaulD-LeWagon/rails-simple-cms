# Pin npm packages by running ./bin/importmap
pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
# pin "@rails/activestorage", to: "activestorage.js"
pin_all_from "app/javascript/controllers", under: "controllers"
pin "cocoon" # @0.1.1
pin "jquery" # @3.7.1
pin "jquery_ujs" # @1.2.3
pin "lodash" # @4.17.21
pin "trix"
pin "@rails/actiontext", to: "actiontext.esm.js"
