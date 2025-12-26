require 'rspec'
require_relative '../lib/properties_service'

RSpec.describe PropertiesService do
    it 'retrieves all property titles' do
        fake_client = double('EasyBrokerClient')
        allow(fake_client).to receive(:get).and_return(
            {
                'content' => [
                    { 'title' => 'Property 1' },
                    { 'title' => 'Property 2' }
                ],
                'pagination' => {
                    'next_page' => nil
                }
            }
        )
        service = PropertiesService.new(fake_client)
        result = service.all_titles
        expect(result).to eq(['Property 1', 'Property 2'])
    end
end