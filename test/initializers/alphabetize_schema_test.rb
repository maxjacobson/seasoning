require "test_helper"

class AlphabetizeSchemaTest < ActiveSupport::TestCase
  test "schema dumps alphabetize columns without changing their database order" do
    pool = ActiveRecord::Base.connection_pool
    pool.with_connection do |connection|
      connection.create_table :schema_order_examples do |t|
        t.string :zebra
        t.string :apple
      end

      schema = ActiveRecord::SchemaDumper.dump(pool, StringIO.new).string

      assert_includes schema, "    t.string \"apple\"\n    t.string \"zebra\""
      assert_equal ["id", "zebra", "apple"], connection.columns(:schema_order_examples).map(&:name)
    end
  end
end
