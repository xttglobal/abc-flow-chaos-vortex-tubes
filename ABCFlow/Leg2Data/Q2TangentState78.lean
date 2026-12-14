/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-60424166875 : ℚ) / 1152921504606846976, (15106041873 : ℚ) / 288230376151711744⟩, ⟨(-33095558341 : ℚ) / 1152921504606846976, (16547779169 : ℚ) / 576460752303423488⟩, ⟨(-47946828033 : ℚ) / 1152921504606846976, (11986707011 : ℚ) / 288230376151711744⟩], ![⟨(-547365217181 : ℚ) / 1152921504606846976, (547365217151 : ℚ) / 1152921504606846976⟩, ⟨(-2179648319 : ℚ) / 9007199254740992, (69748746209 : ℚ) / 288230376151711744⟩, ⟨(-402647214527 : ℚ) / 1152921504606846976, (402647214517 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state78, box78⟩

end ABCFlow.Leg2Tangent.Q2
