# Pagy configuration
# See https://ddnexus.github.io/pagy/

require "pagy/extras/overflow"
require "pagy/extras/bootstrap"

Pagy::DEFAULT[:items] = 12
Pagy::DEFAULT[:size]  = [1, 4, 4, 1]
Pagy::DEFAULT[:overflow] = :last_page
