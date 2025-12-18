import { application } from "./application"

import SearchController from "./search_controller"
import DatepickerController from "./datepicker_controller"
import DropdownController from "./dropdown_controller"
import ModalController from "./modal_controller"
import FlashController from "./flash_controller"
import PriceCalculatorController from "./price_calculator_controller"
import DatesPickerController from "./dates_picker_controller"

application.register("search", SearchController)
application.register("datepicker", DatepickerController)
application.register("dropdown", DropdownController)
application.register("modal", ModalController)
application.register("flash", FlashController)
application.register("price-calculator", PriceCalculatorController)
application.register("dates-picker", DatesPickerController)
