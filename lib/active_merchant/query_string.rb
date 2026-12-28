require 'cgi'

module ActiveMerchant
  module QueryString
    def self.parse(query)
      params = {}

      query.split(/[&;]/).each do |pair|
        key, value = pair.split('=', 2).map { |part| CGI.unescape(part) }
        next unless key

        params[key] ||= []
        params[key] << value if value
      end

      params.default = [].freeze
      params
    end
  end
end
