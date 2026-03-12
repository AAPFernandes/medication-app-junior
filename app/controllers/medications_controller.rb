class MedicationsController < ApplicationController
  before_action :set_medication, only: %i[ show edit update destroy check_contraindication  ]
  def index
    @medications = Medication.all
  end

  def show
  end
  def check_contraindication
    keywords = params[:keywords]
    age      = params[:age].to_i
    gender   = params[:gender]
    @result = ContraindicationChecker.new(keywords, age, gender).call
    render :show
  end

  def new
    @medication = Medication.new
  end

  def edit
  end

  def create
    @medication = Medication.new(medication_params)
    respond_to do |format|
      if @medication.save
        format.html { redirect_to @medication, notice: "Medication was successfully created." }
        format.json { render :show, status: :created, location: @medication }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @medication.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @medication.update(medication_params)
        format.html { redirect_to @medication, notice: "Medication was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @medication }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @medication.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @medication.destroy!
    respond_to do |format|
      format.html { redirect_to medications_path, notice: "Medication was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

  def set_medication
    @medication = Medication.find(params[:id])
  end

  def medication_params
    params.require(:medication).permit(:name, :pzn, :manufacturer, :price, :available)
  end
end
