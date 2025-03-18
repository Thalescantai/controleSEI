class ProcessoSeisController < ApplicationController
  before_action :set_processo_sei, only: %i[ show edit update destroy ]

  # GET /processo_seis or /processo_seis.json
  def index
    @processo_seis = ProcessoSei.all
  end

  # GET /processo_seis/1 or /processo_seis/1.json
  def show
  end

  # GET /processo_seis/new
  def new
    @processo_sei = ProcessoSei.new
  end

  # GET /processo_seis/1/edit
  def edit
  end

  # POST /processo_seis or /processo_seis.json
  def create
    @processo_sei = ProcessoSei.new(processo_sei_params)

    respond_to do |format|
      if @processo_sei.save
        format.html { redirect_to @processo_sei, notice: "Processo sei was successfully created." }
        format.json { render :show, status: :created, location: @processo_sei }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @processo_sei.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /processo_seis/1 or /processo_seis/1.json
  def update
    respond_to do |format|
      if @processo_sei.update(processo_sei_params)
        format.html { redirect_to @processo_sei, notice: "Processo sei was successfully updated." }
        format.json { render :show, status: :ok, location: @processo_sei }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @processo_sei.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /processo_seis/1 or /processo_seis/1.json
  def destroy
    @processo_sei.destroy!

    respond_to do |format|
      format.html { redirect_to processo_seis_path, status: :see_other, notice: "Processo sei was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_processo_sei
      @processo_sei = ProcessoSei.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def processo_sei_params
      params.require(:processo_sei).permit(:numero_processo, :origem_processo, :data_chegada, :prazo, :prazo_final, :situacao)
    end
end
