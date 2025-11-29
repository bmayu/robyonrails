class ProdutosController < ApplicationController
  def index
    @produtos = Produto.all
  end
  def new
    @produto = Produto.new
  end

  def create
    @produto = Produto.new(produto_params)

    if @produto.save
      flash[:success] = "Produto criado com sucesso."
      redirect_to produtos_path
    else
      flash[:error] = "Erro ao criar produto."
      render :new 
    end
  end

  def show
    produto
  end

  def edit
    produto
  end

  def update
    if produto.update(produto_params)
      flash[:success] = "Produto atualizado com sucesso."
      redirect_to produto_path(@produto)
    else
      flash[:error] = "Erro ao atualizar produto."
      render :edit
    end
  end
  
  def destroy
    produto.destroy
    flash[:success] = "Produto deletado com sucesso."
    redirect_to produtos_path
  end

  private

  def produto
    @produto ||= Produto.find(params[:id])  
  end

  def produto_params
    params.require(:produto).permit(:nome, :quantidade, :preco)
  end
end
