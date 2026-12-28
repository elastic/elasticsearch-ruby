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
    module DataRecovery
      module Actions
        # Get recovery sources.
        # Get the logical sources captured in a backup in the platform-managed data recovery repository.
        # This API is intended for internal operator use. Repository, snapshot, and policy identifiers are not exposed.
        # This functionality is subject to potential breaking changes within a
        # minor version, meaning that your referencing code may break when this
        # library is upgraded.
        #
        # @option arguments [String] :backup_id The identifier of the backup, as returned when listing backups. (*Required*)
        # @option arguments [Boolean] :include_incomplete_sources If `true`, include logical sources that were not completely captured in the backup.
        # @option arguments [Time] :master_timeout The period to wait for the master node.
        #  If the master node is not available before the timeout expires, the request fails and returns an error.
        #  To indicate that the request should never timeout, set it to `-1`. Server default: 30s.
        # @option arguments [Integer] :size The maximum number of matching sources to return. The value must be between 1 and 1000. Server default: 100.
        # @option arguments [String, Array<String>] :source_patterns A comma-separated list of source patterns to match. Wildcards and exclusions prefixed with `-` are supported. (*Required*)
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
        def get_recovery_sources(arguments = {})
          request_opts = { endpoint: arguments[:endpoint] || 'data_recovery.get_recovery_sources' }

          defined_params = [:backup_id].each_with_object({}) do |variable, set_variables|
            set_variables[variable] = arguments[variable] if arguments.key?(variable)
          end
          request_opts[:defined_params] = defined_params unless defined_params.empty?

          raise ArgumentError, "Required argument 'backup_id' missing" unless arguments[:backup_id]

          arguments = arguments.clone
          headers = arguments.delete(:headers) || {}

          body = nil

          _backup_id = arguments.delete(:backup_id)

          method = Elasticsearch::API::HTTP_GET
          path   = "_data_recovery/backups/#{Utils.listify(_backup_id)}/sources"
          params = Utils.process_params(arguments)

          Elasticsearch::API::Response.new(
            perform_request(method, path, params, body, headers, request_opts)
          )
        end
      end
    end
  end
end
