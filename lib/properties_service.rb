class PropertiesService
  def initialize(client)
    @client = client
  end

  def all_titles
    page = 1
    titles = []

    loop do
      response = @client.get('properties', { page: page })
      response['content'].each do |property|
        titles << property['title']
      end

      break if response['pagination']['next_page'].nil?
      page += 1
    end
    titles
  end
end
