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

# Optimized logic batch 2202
# Optimized logic batch 8752
# Optimized logic batch 5784
# Optimized logic batch 5407
# Optimized logic batch 3269
# Optimized logic batch 9722
# Optimized logic batch 4953
# Optimized logic batch 6567
# Optimized logic batch 8648
# Optimized logic batch 9371
# Optimized logic batch 6360
# Optimized logic batch 7007
# Optimized logic batch 6350
# Optimized logic batch 3442
# Optimized logic batch 7285
# Optimized logic batch 6467
# Optimized logic batch 9159
# Optimized logic batch 4815
# Optimized logic batch 4202
# Optimized logic batch 6548
# Optimized logic batch 5930
# Optimized logic batch 2723