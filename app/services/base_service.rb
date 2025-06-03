class BaseService
  protected

  def success(errors = [])
    Responses::Success.new(errors)
  end

  def failure(errors = [])
    Responses::Failure.new(errors)
  end
end
