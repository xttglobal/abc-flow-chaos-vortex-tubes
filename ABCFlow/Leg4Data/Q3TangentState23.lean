/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-943931 : ℚ) / 1152921504606846976, (471967 : ℚ) / 576460752303423488⟩, ⟨(-381165 : ℚ) / 576460752303423488, (381153 : ℚ) / 576460752303423488⟩, ⟨(-146247 : ℚ) / 1152921504606846976, (73123 : ℚ) / 576460752303423488⟩], ![⟨(-65547027 : ℚ) / 288230376151711744, (65547029 : ℚ) / 288230376151711744⟩, ⟨(-105902521 : ℚ) / 576460752303423488, (211805047 : ℚ) / 1152921504606846976⟩, ⟨(-4696865 : ℚ) / 144115188075855872, (18787461 : ℚ) / 576460752303423488⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state23, box23⟩

end ABCFlow.Leg4Tangent.Q3
