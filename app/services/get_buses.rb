class GetBuses
  def self.filter(params)
    query = params[:query]
      if query.present?
        Bus.where("name LIKE :q OR source LIKE :q OR destination LIKE :q",
                q: "%#{query}%")
      else
        Bus.all
      end
  end
end
