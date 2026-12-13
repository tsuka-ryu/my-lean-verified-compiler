import LeanVerifiedCompiler.Compile

namespace Correctness

example : ∀ (ρ : Source.Env),
    Wasm.Steps
      ⟨Compile.compileExpr (.add (.var 0) (.lit 1)), ρ, []⟩
      ⟨[], ρ, [ρ 0 + 1]⟩ := by
  intro ρ
  simp only [Compile.compileExpr]
  apply Wasm.Steps.step
  · apply Wasm.Step.localGet
  apply Wasm.Steps.step
  · apply Wasm.Step.i32Const
  apply Wasm.Steps.step
  · apply Wasm.Step.i32Add
  apply Wasm.Steps.refl

end Correctness
