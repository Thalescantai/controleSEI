class AddObservacaoToProcessoSeis < ActiveRecord::Migration[7.2]
  def change
    add_column :processo_seis, :observacao, :string
  end
end
