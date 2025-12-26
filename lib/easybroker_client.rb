require 'faraday'
require 'json'

class EasyBrokerClient
    BASE_URL = 'https://api.stagingeb.com/v1/'
    API_KEY = 'l7u502p8v46ba3ppgvj5y2aad50lb9'
    def initialize()
        @connection = Faraday.new(url: BASE_URL, headers: {
            'X-Authorization' => API_KEY,
            'Content-Type' => 'application/json',
            'Accept' => 'application/json'
        })
    end

    def get(path, params = {})
        response = @connection.get(path, params)
        unless response.success?
            raise "HTTP #{response.status} – #{path}"
        end
        JSON.parse(response.body)
    end
end
