ActiveSupport.on_load(:active_record) do
  ActiveRecord::ConnectionAdapters::OracleEnhancedAdapter.class_eval do
    self.emulate_booleans_from_strings = true
    self.default_sequence_start_value = 1
  end
end
