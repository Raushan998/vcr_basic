require 'rspec'
require_relative 'github'
require_relative 'vcr_config'

RSpec.describe Github do
    describe '#check datatype of response', :vcr do
        it 'can fetch & parse user data' do
            user_response = Github.user("ruby")
            expect(user_response).to be_kind_of(Hash)
            expect(user_response).to have_key(:id)
            expect(user_response).to have_key(:type)
        end
    end
end