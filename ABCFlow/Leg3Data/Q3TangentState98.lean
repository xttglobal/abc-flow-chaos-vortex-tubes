/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-600763530877 : ℚ) / 1152921504606846976, (300381766251 : ℚ) / 576460752303423488⟩, ⟨(-38376597273 : ℚ) / 576460752303423488, (76753194555 : ℚ) / 1152921504606846976⟩, ⟨(-53879630489 : ℚ) / 1152921504606846976, (53879630479 : ℚ) / 1152921504606846976⟩], ![⟨(-348450071065 : ℚ) / 72057594037927936, (1393800283215 : ℚ) / 288230376151711744⟩, ⟨(-322132935679 : ℚ) / 576460752303423488, (644265871371 : ℚ) / 1152921504606846976⟩, ⟨(-109574350571 : ℚ) / 288230376151711744, (438297402269 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state98, box98⟩

end ABCFlow.Leg3Tangent.Q3
