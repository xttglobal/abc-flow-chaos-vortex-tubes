/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-1239043 : ℚ) / 1152921504606846976, (1239045 : ℚ) / 1152921504606846976⟩, ⟨(-999975 : ℚ) / 1152921504606846976, (499987 : ℚ) / 576460752303423488⟩, ⟨(-96007 : ℚ) / 576460752303423488, (96007 : ℚ) / 576460752303423488⟩], ![⟨(-131943199 : ℚ) / 576460752303423488, (263886401 : ℚ) / 1152921504606846976⟩, ⟨(-213052701 : ℚ) / 1152921504606846976, (213052705 : ℚ) / 1152921504606846976⟩, ⟨(-37894057 : ℚ) / 1152921504606846976, (4736757 : ℚ) / 144115188075855872⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state23, box23⟩

end ABCFlow.Leg8Tangent.Q1
