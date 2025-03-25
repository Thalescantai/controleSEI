class ProcessoSei < ApplicationRecord
  scope :filtered, ->(params) {
    query = all
    query = query.where(numero_processo: params[:numero_processo]) if params[:numero_processo].present?
    query = query.where("origem_processo ILIKE ?", "%#{params[:origem_processo]}%") if params[:origem_processo].present?
    query = query.where(data_chegada: params[:data_chegada]) if params[:data_chegada].present?
    query = query.where(prazo: params[:prazo]) if params[:prazo].present?
    query = query.where(prazo_final: params[:prazo_final]) if params[:prazo_final].present?
    query = query.where(situacao: params[:situacao]) if params[:situacao].present?
    query
  }
end
