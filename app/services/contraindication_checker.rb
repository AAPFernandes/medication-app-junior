class ContraindicationChecker
  def initialize(keywords_input, age, gender)
    @keywords_input = keywords_input
    @age = age
    @gender = gender
  end

  def call
    rules = ContraindicationRule.all
    matched_labels = []
    rules.each do |rule|
      keyword_match = rule.keyword.blank? || @keywords_input.include?(rule.keyword.downcase)
      age_match     = rule.min_age.blank? || @age >= rule.min_age
      gender_match  = rule.gender.blank?  || rule.gender == @gender
      if keyword_match && age_match && gender_match
        matched_labels << rule.result_label
      end
    end
    if matched_labels.include?("contraindicated")
      "contraindicated"
    elsif matched_labels.include?("caution")
      "caution"
    elsif matched_labels.include?("suitable")
      "suitable"
    else
      "unknown"
    end
  end
end
