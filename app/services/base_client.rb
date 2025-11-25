class BaseClient
  def self.connection
    @connection ||= Faraday.new(url: base_url) do |conn|
      conn.headers['Content-Type'] = 'application/json'
      conn.adapter Faraday.default_adapter 
    end
  end

  def self.handle_response(response)
    if response.success?
      JSON.parse(response.body)
    else
      raise "API request failed with status #{response.status}: #{response.body}"
    end
  end

  def self.base_url
    # implement this in child classes
    raise NotImplementedError, "Child class must implement 'base_url'"
  end
end
