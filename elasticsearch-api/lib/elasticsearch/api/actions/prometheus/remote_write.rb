# Licensed to Elasticsearch B.V. under one or more contributor
# license agreements. See the NOTICE file distributed with
# this work for additional information regarding copyright
# ownership. Elasticsearch B.V. licenses this file to you under
# the Apache License, Version 2.0 (the "License"); you may
# not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#   http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.
#
# This code was automatically generated from the Elasticsearch Specification
# See https://github.com/elastic/elasticsearch-specification
# See Elasticsearch::ES_SPECIFICATION_COMMIT for commit hash.
module Elasticsearch
  module API
    module Prometheus
      module Actions
        # Ingest Prometheus remote write data.
        # Index Prometheus time series into metrics data streams.
        # The request body is a Prometheus remote write 1.0 message: a protobuf `WriteRequest` sent with the content type `application/x-protobuf`, usually snappy-compressed (`Content-Encoding: snappy`).
        # A message that declares another `proto` parameter in its content type is rejected with `415 Unsupported Media Type`, so that Prometheus can fall back to remote write 1.0.
        # Samples go to the `metrics-{dataset}.prometheus-{namespace}` data stream.
        # In 9.6 and later, exemplars go to the `exemplars-{dataset}.prometheus-{namespace}` data stream.
        # The `data_stream_dataset` and `data_stream_namespace` labels of a time series override the dataset and namespace from the path.
        # This functionality is in technical preview and is ready for evaluation. Use with
        # caution in production; it is not recomme  nded for mission-critical workloads. Elastic
        # will work to fix any issues, but features in technical preview are not subject to the
        # support SLA of official GA features. Specific Support terms apply.
        #
        # @option arguments [String] :dataset The data stream dataset. The value is sanitized rather than rejected. Server default: generic.
        # @option arguments [String] :namespace The data stream namespace. The value is sanitized rather than rejected. Server default: default.
        # @option arguments [Boolean] :error_trace When set to `true` Elasticsearch will include the full stack trace of errors
        #  when they occur.
        # @option arguments [String, Array<String>] :filter_path Comma-separated list of filters in dot notation which reduce the response
        #  returned by Elasticsearch.
        # @option arguments [Boolean] :human When set to `true` will return statistics in a format suitable for humans.
        #  For example `"exists_time": "1h"` for humans and
        #  `"exists_time_in_millis": 3600000` for computers. When disabled the human
        #  readable values will be omitted. This makes sense for responses being consumed
        #  only by machines.
        # @option arguments [Boolean] :pretty If set to `true` the returned JSON will be "pretty-formatted". Only use
        #  this option for debugging only.
        # @option arguments [Hash] :headers Custom HTTP headers
        # @option arguments [Hash] :body write_message
        #
        # @see https://www.elastic.co/docs/api/elasticsearch/operation/operation-prometheus-remote-write
        #
        def remote_write(arguments = {})
          request_opts = { endpoint: arguments[:endpoint] || 'prometheus.remote_write' }

          defined_params = [:dataset, :namespace].each_with_object({}) do |variable, set_variables|
            set_variables[variable] = arguments[variable] if arguments.key?(variable)
          end
          request_opts[:defined_params] = defined_params unless defined_params.empty?

          raise ArgumentError, "Required argument 'body' missing" unless arguments[:body]

          arguments = arguments.clone
          headers = arguments.delete(:headers) || {}

          body = arguments.delete(:body)

          _dataset = arguments.delete(:dataset)

          _namespace = arguments.delete(:namespace)

          method = Elasticsearch::API::HTTP_POST
          path   = if _dataset && _namespace
                     "_prometheus/metrics/#{Utils.listify(_dataset)}/#{Utils.listify(_namespace)}/api/v1/write"
                   elsif _dataset
                     "_prometheus/metrics/#{Utils.listify(_dataset)}/api/v1/write"
                   else
                     '_prometheus/api/v1/write'
                   end
          params = Utils.process_params(arguments)

          Elasticsearch::API::Response.new(
            perform_request(method, path, params, body, headers, request_opts)
          )
        end
      end
    end
  end
end
