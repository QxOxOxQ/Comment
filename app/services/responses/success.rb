module Responses
  class Success
    attr_reader :errors

    def initialize(errors = [])
      @errors = errors
    end

    def success?
      true
    end
  end
end
