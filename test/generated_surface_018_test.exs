defmodule DSPex.GeneratedSurface018Test do
  use ExUnit.Case, async: true

  test "SnakeBridge 0.18 generated DSPy default arities are available" do
    expected = [
      {Dspy.LM, :new, 1},
      {Dspy.LM, :new, 2},
      {Dspy.PredictClass, :forward, 1},
      {Dspy.PredictClass, :forward, 2},
      {Dspy.PredictClass, :new, 1},
      {Dspy.ChainOfThought, :new, 1},
      {Dspy.Example, :new, 0},
      {Dspy.Example, :new, 1},
      {Dspy.BootstrapFewShot, :new, 0},
      {Dspy.Experimental.Noul, :new, 0},
      {Dspy.BoundingBox, :new, 0},
      {Dspy.Adapters.Prompt, :__snakebridge_library__, 0},
      {Dspy.Clients.Engines.StreamingEngine, :__snakebridge_library__, 0},
      {Dspy.Predict.RLM, :new, 1},
      {Dspy.Predict.RLM, :new, 9}
    ]

    Enum.each(expected, fn {module, function, arity} ->
      assert {:module, ^module} = Code.ensure_loaded(module)

      assert function_exported?(module, function, arity),
             "expected #{inspect(module)}.#{function}/#{arity}"
    end)
  end
end
