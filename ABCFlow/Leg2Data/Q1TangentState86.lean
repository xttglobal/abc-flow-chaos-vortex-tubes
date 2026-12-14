/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-27238241751 : ℚ) / 144115188075855872, (108952966567 : ℚ) / 576460752303423488⟩, ⟨(-67119167143 : ℚ) / 1152921504606846976, (33559583567 : ℚ) / 576460752303423488⟩, ⟨(-6109492867 : ℚ) / 144115188075855872, (48875942941 : ℚ) / 1152921504606846976⟩], ![⟨(-1915612984597 : ℚ) / 1152921504606846976, (1915612983983 : ℚ) / 1152921504606846976⟩, ⟨(-281222993995 : ℚ) / 576460752303423488, (562445987977 : ℚ) / 1152921504606846976⟩, ⟨(-409146036747 : ℚ) / 1152921504606846976, (204573018377 : ℚ) / 576460752303423488⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state86, box86⟩

end ABCFlow.Leg2Tangent.Q1
