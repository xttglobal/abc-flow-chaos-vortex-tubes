/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State105
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box105 : Fin 2 → JetChecker.Box := ![![⟨(-284028496429 : ℚ) / 576460752303423488, (568056996959 : ℚ) / 1152921504606846976⟩, ⟨(-223740565597 : ℚ) / 1152921504606846976, (223740565605 : ℚ) / 1152921504606846976⟩, ⟨(-48219381769 : ℚ) / 576460752303423488, (96438763541 : ℚ) / 1152921504606846976⟩], ![⟨(-589086661079 : ℚ) / 144115188075855872, (4712693283455 : ℚ) / 1152921504606846976⟩, ⟨(-1587658553255 : ℚ) / 1152921504606846976, (49614329789 : ℚ) / 36028797018963968⟩, ⟨(-80592406153 : ℚ) / 144115188075855872, (322369624613 : ℚ) / 576460752303423488⟩]]

def state105 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state105, box105⟩

end ABCFlow.Leg4Tangent.Q1
