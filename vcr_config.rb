require 'vcr'
require 'webmock'

VCR.configure do |c|
    c.cassette_library_dir = 'spec/vcr'
    c.hook_into :webmock
    c.configure_rspec_metadata!
    c.after_http_request do |request, response|
        puts "Request: #{request.method} #{request.uri}"
        puts "Response: #{response.status.code}"
    end
end