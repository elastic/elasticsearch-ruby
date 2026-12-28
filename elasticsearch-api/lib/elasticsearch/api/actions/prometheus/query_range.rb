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
        # Run a PromQL range query.
        # Evaluate a PromQL expression over a time range and return matrix data.
        # The endpoint mirrors the Prometheus `/api/v1/query_range` endpoint.
        # GET requests send parameters in the query string.
        # On Serverless and on Elasticsearch 9.5.0 and later, POST requests send the same parameters as an `application/x-www-form-urlencoded` body.
        # Form-encoded POST requests are accepted only on authenticated TLS connections.
        # If you send the same parameter in both the query string and the form body, the API returns `400` with the standard Elasticsearch error body.
        # This functionality is in technical preview and is ready for evaluation. Use with
        # caution in production; it is not recomme  nded for mission-critical workloads. Elastic
        # will work to fix any issues, but features in technical preview are not subject to the
        # support SLA of official GA features. Specific Support terms apply.
        #
        # @option arguments [String] :index An index expression that restricts which indices are considered, for example `metrics-generic.prometheus-*`.
        #  If you omit it, the default expression `metrics-*` is used.
        #  Only indices with `index.mode: time_series` are considered.
        #  An alias is accepted and index privileges are checked against that alias name.
        # @option arguments [String] :query The PromQL expression to evaluate. (*Required*)
        # @option arguments [String] :start The start of the range, as an RFC 3339 timestamp or Unix time in seconds. (*Required*)
        # @option arguments [String] :end The end of the range, as an RFC 3339 timestamp or Unix time in seconds. (*Required*)
        # @option arguments [String] :step The resolution between samples, as a number of seconds or a duration such as `30s` or `1h30m`.
        #  If `(end - start) / step` is greater than 11,000, or the division overflows, the response is `400` with `errorType` `bad_data`. (*Required*)
        # @option arguments [Integer] :limit The maximum number of series to return.
        #  `0` means no limit from the request.
        #  The cluster can still truncate the response at `esql.query.timeseries_result_truncation_max_size`. Server default: 0.
        # @option arguments [String] :timeout The evaluation timeout, as a number of seconds or a duration such as `30s`.
        #  It must be positive: `0` is rejected with status code `400`.
        #  The default and the maximum are the `xpack.prometheus.query.timeout` cluster setting.
        #  A request can only lower that cap.
        #  Set the cluster setting to `-1` to remove the default and the maximum; a positive `timeout` is then uncapped.
        #  When the timeout elapses, the response is `503` with `errorType` `timeout`. Server default: 2m.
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
        #
        # @see https://www.elastic.co/docs/api/doc/elasticsearch/operation/operation-prometheus-query-range
        #
        def query_range(arguments = {})
          request_opts = { endpoint: arguments[:endpoint] || 'prometheus.query_range' }

          defined_params = [:index].each_with_object({}) do |variable, set_variables|
            set_variables[variable] = arguments[variable] if arguments.key?(variable)
          end
          request_opts[:defined_params] = defined_params unless defined_params.empty?

          arguments = arguments.clone
          headers = arguments.delete(:headers) || {}

          body = nil

          _index = arguments.delete(:index)

          method = Elasticsearch::API::HTTP_GET
          path   = if _index
                     "_prometheus/#{Utils.listify(_index)}/api/v1/query_range"
                   else
                     '_prometheus/api/v1/query_range'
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
