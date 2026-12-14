/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-2165863543 : ℚ) / 1152921504606846976, (1082931271 : ℚ) / 576460752303423488⟩, ⟨(-429103991 : ℚ) / 576460752303423488, (429103987 : ℚ) / 576460752303423488⟩, ⟨(-174353983 : ℚ) / 288230376151711744, (697415931 : ℚ) / 1152921504606846976⟩], ![⟨(-768751099 : ℚ) / 9007199254740992, (49200070175 : ℚ) / 576460752303423488⟩, ⟨(-8980769903 : ℚ) / 1152921504606846976, (8980769897 : ℚ) / 1152921504606846976⟩, ⟨(-3411879483 : ℚ) / 576460752303423488, (6823758967 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state56, box56⟩

end ABCFlow.Leg8Tangent.Q2
