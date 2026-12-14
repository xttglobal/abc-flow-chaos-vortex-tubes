/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-132423821 : ℚ) / 1152921504606846976, (66211837 : ℚ) / 576460752303423488⟩, ⟨(-13686687 : ℚ) / 576460752303423488, (27373365 : ℚ) / 1152921504606846976⟩, ⟨(-2601741 : ℚ) / 144115188075855872, (20813929 : ℚ) / 1152921504606846976⟩], ![⟨(-7667152367 : ℚ) / 576460752303423488, (3833576157 : ℚ) / 288230376151711744⟩, ⟨(-687175605 : ℚ) / 576460752303423488, (1374351205 : ℚ) / 1152921504606846976⟩, ⟨(-626683711 : ℚ) / 1152921504606846976, (9791933 : ℚ) / 18014398509481984⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state45, box45⟩

end ABCFlow.Leg2Tangent.Q1
