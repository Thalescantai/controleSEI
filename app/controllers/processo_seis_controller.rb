class ProcessoSeisController < ApplicationController
  before_action :set_processo_sei, only: %i[show edit update destroy]

  # GET /processo_seis or /processo_seis.json
  def index
    @processo_seis = ProcessoSei.filtered(params).page(params[:page]).per(50)
    @processo_seis_card_1 = ProcessoSei.where(prazo_final: 15.days.from_now..30.days.from_now)
    @processo_seis_card_2 = ProcessoSei.where(prazo_final: 3.days.from_now..14.days.from_now)
    @processo_seis_card_3 = ProcessoSei.where(prazo_final: Date.today..2.days.from_now)
    # Listas para os selects
    @numero_processos = ProcessoSei.pluck(:numero_processo).uniq
    @origens = ProcessoSei.pluck(:origem_processo).uniq
    @datas_chegada = ProcessoSei.pluck(:data_chegada).uniq
    @prazos = ProcessoSei.pluck(:prazo).uniq
    @prazos_finais = ProcessoSei.pluck(:prazo_final).uniq
  end



  # GET /processo_seis/1 or /processo_seis/1.json
  def show
    @processo_sei = ProcessoSei.find(params[:id])
  end

  # GET /processo_seis/new
  def new
    @processo_sei = ProcessoSei.new
  end

  # GET /processo_seis/1/edit
  def edit; end

  # POST /processo_seis or /processo_seis.json
  def create
    @processo_sei = ProcessoSei.new(processo_sei_params)

    if @processo_sei.save
      redirect_to @processo_sei, notice: "Processo SEI foi criado com sucesso."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /processo_seis/1 or /processo_seis/1.json
  def update
    if @processo_sei.update(processo_sei_params)
      redirect_to @processo_sei, notice: "Processo SEI foi atualizado com sucesso."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /processo_seis/1 or /processo_seis/1.json
  def destroy
    @processo_sei.destroy!
    redirect_to processo_seis_path, status: :see_other, notice: "Processo SEI foi excluído com sucesso."
  end

  private

  # Use callbacks para carregar o recurso antes de ações específicas
  def set_processo_sei
    @processo_sei = ProcessoSei.find(params[:id])
  end

  # Apenas permitir parâmetros confiáveis
  def processo_sei_params
    params.require(:processo_sei).permit(:numero_processo, :origem_processo, :data_chegada, :prazo, :prazo_final, :situacao, :observacao, :associado, :responsavel, :localizacao, :assunto)
  end
end
