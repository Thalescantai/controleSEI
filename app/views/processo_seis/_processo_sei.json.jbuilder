json.extract! processo_sei, :id, :numero_processo, :origem_processo, :data_chegada, :prazo, :prazo_final, :situacao, :created_at, :updated_at
json.url processo_sei_url(processo_sei, format: :json)
