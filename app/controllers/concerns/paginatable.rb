module Paginatable
  extend ActiveSupport::Concern
    DEFAULT_SORT_BY = 'created_at'.freeze
    DEFAULT_SORT_DIR = 'desc'.freeze
    VALID_SORT_DIRECTIONS = %w[asc desc].freeze

    included do
      class_attribute :sortable_fields, instance_predicate: false, default: []
    end

    class_methods do
      def sortable(*fields)
        self.sortable_fields = fields.map(&:to_s)
      end
    end

    def paginated_and_sorted(scope)
      sort_by = self.class.sortable_fields.include?(params[:sort_by]) ? params[:sort_by] : DEFAULT_SORT_BY
      sort_dir = VALID_SORT_DIRECTIONS.include?(params[:sort_dir]) ? params[:sort_dir] : DEFAULT_SORT_DIR
      scope.order(sort_by => sort_dir).page(params[:page]).per(params[:per_page] || 10)
    end
end