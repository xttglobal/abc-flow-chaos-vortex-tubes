/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-563249 : ℚ) / 1152921504606846976, (35203 : ℚ) / 72057594037927936⟩, ⟨(-57115 : ℚ) / 144115188075855872, (228459 : ℚ) / 576460752303423488⟩, ⟨(-49897 : ℚ) / 576460752303423488, (6237 : ℚ) / 72057594037927936⟩], ![⟨(-79749709 : ℚ) / 576460752303423488, (79749711 : ℚ) / 576460752303423488⟩, ⟨(-129469249 : ℚ) / 1152921504606846976, (129469249 : ℚ) / 1152921504606846976⟩, ⟨(-6777291 : ℚ) / 288230376151711744, (27109163 : ℚ) / 1152921504606846976⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state20, box20⟩

end ABCFlow.Leg4Tangent.Q2
