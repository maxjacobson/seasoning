module AlphabetizeSchema
  def initialize(connection, ...)
    super(WrappedConnection.new(connection), ...)
  end

  class WrappedConnection
    delegate_missing_to :@connection

    def initialize(connection)
      @connection = connection
    end

    def columns(...)
      columns = @connection.columns(...)
      if columns.is_a?(Hash)
        columns.transform_values { |table_columns| table_columns.sort_by(&:name) }
      else
        columns.sort_by(&:name)
      end
    end

    def send(name, ...)
      if respond_to?(name, true)
        super
      else
        @connection.send(name, ...)
      end
    end
  end
end

ActiveSupport.on_load(:active_record) do
  ActiveRecord::SchemaDumper.prepend(AlphabetizeSchema)
end
