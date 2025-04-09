class AddLocalizacaoEAssuntoToProcessoSeis < ActiveRecord::Migration[7.2]
  def change
    add_column :processo_seis, :localizacao, :string
    add_column :processo_seis, :assunto, :string
  end
end
