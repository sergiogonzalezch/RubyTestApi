require_relative '../lib/easybroker_client'
require_relative '../lib/properties_service'

client = EasyBrokerClient.new()
service = PropertiesService.new(client)

service.all_titles.each do |title|
  puts title
end
