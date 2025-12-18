# Concern for search functionality
module Searchable
  extend ActiveSupport::Concern

  class_methods do
    def search(query)
      return all if query.blank?

      where(search_condition(query))
    end

    private

    def search_condition(query)
      searchable_columns.map do |column|
        arel_table[column].matches("%#{sanitize_sql_like(query)}%")
      end.reduce(:or)
    end

    # Override in model to specify searchable columns
    def searchable_columns
      [:name]
    end
  end
end
