class Controller
  def initialize(cookbook)
    @cookbook = cookbook
    @view = View.new
  end

  def list
    list_all_recipes
  end

  def add
    # 1. Perguntar o nome da recipe
    name = @view.ask_name
    # 2. Perguntar a description da recipe
    description = @view.ask_description
    # 3. Criar uma nova instancia de recipe
    recipe = Recipe.new(name, description)
    # 4. Armazenar no cookbook
    @cookbook.create(recipe)
  end

  def remove
    # 1. Mostrar as receitas
    list_all_recipes
    # 2. Perguntar qual o index da receita
    index = @view.ask_index
    # 3. mandar o cookbook apagar a receita
    @cookbook.destroy(index)
  end

  private

  def list_all_recipes
    # 1. Recuperar todas as receitas do cookbook
    recipes = @cookbook.all
    # 2. Mandar a view mostrar as receitas
    @view.display_list(recipes)
  end
end
