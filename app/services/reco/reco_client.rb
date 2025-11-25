module Reco
  class RecoClient < BaseClient
    def self.base_url
      'http://reco_backend:3001'
    end
  end
end