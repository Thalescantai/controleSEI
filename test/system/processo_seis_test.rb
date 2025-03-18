require "application_system_test_case"

class ProcessoSeisTest < ApplicationSystemTestCase
  setup do
    @processo_sei = processo_seis(:one)
  end

  test "visiting the index" do
    visit processo_seis_url
    assert_selector "h1", text: "Processo seis"
  end

  test "should create processo sei" do
    visit processo_seis_url
    click_on "New processo sei"

    fill_in "Data chegada", with: @processo_sei.data_chegada
    fill_in "Numero processo", with: @processo_sei.numero_processo
    fill_in "Origem processo", with: @processo_sei.origem_processo
    fill_in "Prazo", with: @processo_sei.prazo
    fill_in "Prazo final", with: @processo_sei.prazo_final
    fill_in "Situacao", with: @processo_sei.situacao
    click_on "Create Processo sei"

    assert_text "Processo sei was successfully created"
    click_on "Back"
  end

  test "should update Processo sei" do
    visit processo_sei_url(@processo_sei)
    click_on "Edit this processo sei", match: :first

    fill_in "Data chegada", with: @processo_sei.data_chegada
    fill_in "Numero processo", with: @processo_sei.numero_processo
    fill_in "Origem processo", with: @processo_sei.origem_processo
    fill_in "Prazo", with: @processo_sei.prazo
    fill_in "Prazo final", with: @processo_sei.prazo_final
    fill_in "Situacao", with: @processo_sei.situacao
    click_on "Update Processo sei"

    assert_text "Processo sei was successfully updated"
    click_on "Back"
  end

  test "should destroy Processo sei" do
    visit processo_sei_url(@processo_sei)
    click_on "Destroy this processo sei", match: :first

    assert_text "Processo sei was successfully destroyed"
  end
end
