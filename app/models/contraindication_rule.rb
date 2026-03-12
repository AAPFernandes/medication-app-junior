class ContraindicationRule < ApplicationRecord
  validates :keyword, presence: true
  validates :result_label, presence: true, inclusion: { in: [ "contraindicated", "caution", "suitable" ] }
end
