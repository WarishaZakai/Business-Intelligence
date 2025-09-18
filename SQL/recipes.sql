Use Recipes;

SELECT Ingredients.IngredientID, Ingredients.IngredientName, Recipe_Ingredients.RecipeID
FROM Ingredients LEFT JOIN Recipe_Ingredients ON Ingredients.IngredientID = Recipe_Ingredients.IngredientID
WHERE Recipe_Ingredients.RecipeID IS NULL;