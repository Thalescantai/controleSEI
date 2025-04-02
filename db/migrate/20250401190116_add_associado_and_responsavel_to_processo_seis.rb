class AddAssociadoAndResponsavelToProcessoSeis < ActiveRecord::Migration[7.2]
  def change
    add_column :processo_seis, :associado, :string
    add_column :processo_seis, :responsavel, :string
  end
end
