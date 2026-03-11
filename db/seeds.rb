ContraindicationRule.destroy_all
Medication.destroy_all

ContraindicationRule.create!(keyword: "pregnancy", gender: "f", result_label: "contraindicated")
ContraindicationRule.create!(keyword: "kidney", min_age: 65, result_label: "caution")
ContraindicationRule.create!(keyword: "hypertension", result_label: "suitable")

Medication.create!(name: "Aspirin",    pzn: "00031483", manufacturer: "Bayer",      price: 4.99,  available: true)
Medication.create!(name: "Ibuprofen",  pzn: "00059905", manufacturer: "Ratiopharm", price: 6.49,  available: true)
Medication.create!(name: "Metformin",  pzn: "00402483", manufacturer: "Hexal",      price: 12.99, available: true)
Medication.create!(name: "Lisinopril", pzn: "01343962", manufacturer: "Stada",      price: 8.79,  available: false)
