/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-181886614847 : ℚ) / 288230376151711744, (11367913411 : ℚ) / 18014398509481984⟩, ⟨(-172776128081 : ℚ) / 1152921504606846976, (21597016011 : ℚ) / 144115188075855872⟩, ⟨(-41442057427 : ℚ) / 576460752303423488, (82884114851 : ℚ) / 1152921504606846976⟩], ![⟨(-5356112283045 : ℚ) / 1152921504606846976, (5356112288943 : ℚ) / 1152921504606846976⟩, ⟨(-278354780175 : ℚ) / 288230376151711744, (278354780175 : ℚ) / 288230376151711744⟩, ⟨(-252809461661 : ℚ) / 576460752303423488, (126404730831 : ℚ) / 288230376151711744⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state101, box101⟩

end ABCFlow.Leg8Tangent.Q0
