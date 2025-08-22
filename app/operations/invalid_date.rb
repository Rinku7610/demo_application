class InvalidDate
  def self.invalid?(journeydate)
    date = Date.parse(journeydate)
  
 if journeydate.blank? || date<Date.today
    return true
 end

  end
end