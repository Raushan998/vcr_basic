require 'faraday'
require 'json'

class Github
    class << self
        def user(name)
           url = "https://api.github.com/users/#{name}"

           data = Faraday.get(url).body
           JSON.parse(data, symbolize_names: true)
        end
    end
end
