/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-33061135797 : ℚ) / 72057594037927936, (132244543029 : ℚ) / 288230376151711744⟩, ⟨(-112014224197 : ℚ) / 1152921504606846976, (112014224203 : ℚ) / 1152921504606846976⟩, ⟨(-32800923277 : ℚ) / 576460752303423488, (65601846551 : ℚ) / 1152921504606846976⟩], ![⟨(-4205028755873 : ℚ) / 1152921504606846976, (4205028758159 : ℚ) / 1152921504606846976⟩, ⟨(-855220238339 : ℚ) / 1152921504606846976, (855220238323 : ℚ) / 1152921504606846976⟩, ⟨(-499856869647 : ℚ) / 1152921504606846976, (499856869659 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state90, box90⟩

end ABCFlow.Leg7Tangent.Q3
