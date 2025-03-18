require "test_helper"

class ProcessoSeisControllerTest < ActionDispatch::IntegrationTest
  setup do
    @processo_sei = processo_seis(:one)
  end

  test "should get index" do
    get processo_seis_url
    assert_response :success
  end

  test "should get new" do
    get new_processo_sei_url
    assert_response :success
  end

  test "should create processo_sei" do
    assert_difference("ProcessoSei.count") do
      post processo_seis_url, params: { processo_sei: { data_chegada: @processo_sei.data_chegada, numero_processo: @processo_sei.numero_processo, origem_processo: @processo_sei.origem_processo, prazo: @processo_sei.prazo, prazo_final: @processo_sei.prazo_final, situacao: @processo_sei.situacao } }
    end

    assert_redirected_to processo_sei_url(ProcessoSei.last)
  end

  test "should show processo_sei" do
    get processo_sei_url(@processo_sei)
    assert_response :success
  end

  test "should get edit" do
    get edit_processo_sei_url(@processo_sei)
    assert_response :success
  end

  test "should update processo_sei" do
    patch processo_sei_url(@processo_sei), params: { processo_sei: { data_chegada: @processo_sei.data_chegada, numero_processo: @processo_sei.numero_processo, origem_processo: @processo_sei.origem_processo, prazo: @processo_sei.prazo, prazo_final: @processo_sei.prazo_final, situacao: @processo_sei.situacao } }
    assert_redirected_to processo_sei_url(@processo_sei)
  end

  test "should destroy processo_sei" do
    assert_difference("ProcessoSei.count", -1) do
      delete processo_sei_url(@processo_sei)
    end

    assert_redirected_to processo_seis_url
  end
end
