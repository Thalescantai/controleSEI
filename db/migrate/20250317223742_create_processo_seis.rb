class CreateProcessoSeis < ActiveRecord::Migration[7.2]
  def change
    create_table :processo_seis do |t|
      t.string :numero_processo
      t.string :origem_processo
      t.date :data_chegada
      t.date :prazo
      t.date :prazo_final
      t.string :situacao

      t.timestamps
    end
  end
end
