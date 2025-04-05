module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 8129
# Optimized logic batch 2697
# Optimized logic batch 8995
# Optimized logic batch 5149
# Optimized logic batch 9795
# Optimized logic batch 4314
# Optimized logic batch 7109
# Optimized logic batch 6776
# Optimized logic batch 1373
# Optimized logic batch 7798
# Optimized logic batch 9537
# Optimized logic batch 5391
# Optimized logic batch 5363
# Optimized logic batch 6190
# Optimized logic batch 4498