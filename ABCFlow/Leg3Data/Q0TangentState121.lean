/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-1048622050219 : ℚ) / 576460752303423488, (1048622050049 : ℚ) / 576460752303423488⟩, ⟨(-198465236201 : ℚ) / 288230376151711744, (396930472415 : ℚ) / 576460752303423488⟩, ⟨(-271233757555 : ℚ) / 1152921504606846976, (271233757579 : ℚ) / 1152921504606846976⟩], ![⟨(-15740090302507 : ℚ) / 1152921504606846976, (15740090303611 : ℚ) / 1152921504606846976⟩, ⟨(-2917309383761 : ℚ) / 576460752303423488, (364663672969 : ℚ) / 72057594037927936⟩, ⟨(-1961285347659 : ℚ) / 1152921504606846976, (1961285347645 : ℚ) / 1152921504606846976⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state121, box121⟩

end ABCFlow.Leg3Tangent.Q0
