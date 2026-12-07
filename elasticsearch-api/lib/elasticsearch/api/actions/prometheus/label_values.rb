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
        # Get Prometheus label values.
        # Get the sorted deduplicated values of one label on the matching time series.
        # Label names can use the OpenMetrics `U__` encoding for characters that are not valid in Prometheus label names.
        # An unknown label returns an empty list.
        # The endpoint mirrors the Prometheus `/api/v1/label/{name}/values` endpoint.
        # This functionality is in technical preview and is ready for evaluation. Use with
        # caution in production; it is not recomme  nded for mission-critical workloads. Elastic
        # will work to fix any issues, but features in technical preview are not subject to the
        # support SLA of official GA features. Specific Support terms apply.
        #
        # @option arguments [String] :name The name of the label. (*Required*)
        # @option arguments [String] :index An index expression that restricts which indices are considered, for example `metrics-generic.prometheus-*`.
        #  If you omit it, the default expression `metrics-*` is used.
        #  Only indices with `index.mode: time_series` are considered.
        #  An alias is accepted and index privileges are checked against that alias name.
        # @option arguments [Array<String>] :match[] Repeated series selectors, for example `up{job="prometheus"}`. If you omit all of them, every series in the time range is considered.
        # @option arguments [String] :start The start of the time range, as an RFC 3339 timestamp or Unix time in seconds.
        #  Defaults to 24 hours before `end`.
        # @option arguments [String] :end The end of the time range, as an RFC 3339 timestamp or Unix time in seconds.
        #  Defaults to the current time.
        # @option arguments [Integer] :limit The maximum number of label values to return.
        #  `0` means no limit from the request.
        #  The cluster can still truncate the response with the `esql.query.result_truncation_max_size` setting. Server default: 0.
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
        # @see https://www.elastic.co/docs/api/doc/elasticsearch/operation/operation-prometheus-label-values
        #
        def label_values(arguments = {})
          request_opts = { endpoint: arguments[:endpoint] || 'prometheus.label_values' }

          defined_params = [:name, :index].each_with_object({}) do |variable, set_variables|
            set_variables[variable] = arguments[variable] if arguments.key?(variable)
          end
          request_opts[:defined_params] = defined_params unless defined_params.empty?

          raise ArgumentError, "Required argument 'name' missing" unless arguments[:name]

          arguments = arguments.clone
          headers = arguments.delete(:headers) || {}

          body = nil

          _name = arguments.delete(:name)

          _index = arguments.delete(:index)

          method = Elasticsearch::API::HTTP_GET
          path   = if _index && _name
                     "_prometheus/#{Utils.listify(_index)}/api/v1/label/#{Utils.listify(_name)}/values"
                   else
                     "_prometheus/api/v1/label/#{Utils.listify(_name)}/values"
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
