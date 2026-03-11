json.extract! medication, :id, :name, :pzn, :manufacturer, :price, :available, :created_at, :updated_at
json.url medication_url(medication, format: :json)
