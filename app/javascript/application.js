// Entry point for the build script in your package.json
import "@hotwired/turbo-rails"
import "./controllers"
import * as bootstrap from "bootstrap"


import "@fortawesome/fontawesome-free/js/all";

// Importar todos os CSS das bibliotecas
import "@mdi/font/css/materialdesignicons.css"
import "feather-icons"
import "typicons.font/src/font/typicons.css"
import "simple-line-icons/css/simple-line-icons.css"
import "bootstrap-datepicker/dist/css/bootstrap-datepicker.min.css"

import "datatables.net-bs4/css/dataTables.bootstrap4.css"
import "datatables.net-select-bs4/css/select.bootstrap4.css"

// Se precisar do JavaScript do DataTables
import "datatables.net"
import "datatables.net-bs4"
import "datatables.net-select"

// Client Side Validations
import '@client-side-validations/client-side-validations/src'
