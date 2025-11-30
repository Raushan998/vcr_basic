require 'rspec'
require_relative 'github'
require_relative 'vcr_config'

describe Github do
    let(:user_response) { VCR.use_cassette("github/user"){
            Github.user("ruby") 
        }
    }

    it 'can fetch & parse user data' do
        expect(user_response).to be_kind_of(Hash)
        expect(user_response).to have_key(:id)
        expect(user_response).to have_key(:type)
    end
end