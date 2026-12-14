/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State25
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box25 : Fin 2 → JetChecker.Box := ![![⟨(-183753 : ℚ) / 144115188075855872, (735015 : ℚ) / 576460752303423488⟩, ⟨(-1160845 : ℚ) / 1152921504606846976, (290209 : ℚ) / 288230376151711744⟩, ⟨(-14023 : ℚ) / 72057594037927936, (14023 : ℚ) / 72057594037927936⟩], ![⟨(-188606075 : ℚ) / 576460752303423488, (377212157 : ℚ) / 1152921504606846976⟩, ⟨(-296639469 : ℚ) / 1152921504606846976, (37079935 : ℚ) / 144115188075855872⟩, ⟨(-6385437 : ℚ) / 144115188075855872, (51083497 : ℚ) / 1152921504606846976⟩]]

def state25 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state25, box25⟩

end ABCFlow.Leg3Tangent.Q0
