/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2524942512765 : ℚ) / 576460752303423488, (5049885025419 : ℚ) / 1152921504606846976⟩, ⟨(-657815865351 : ℚ) / 1152921504606846976, (82226983171 : ℚ) / 144115188075855872⟩, ⟨(-44864275925 : ℚ) / 288230376151711744, (89728551855 : ℚ) / 576460752303423488⟩], ![⟨(-35593186224433 : ℚ) / 1152921504606846976, (35593186223013 : ℚ) / 1152921504606846976⟩, ⟨(-2272355512385 : ℚ) / 576460752303423488, (2272355512373 : ℚ) / 576460752303423488⟩, ⟨(-1219849636929 : ℚ) / 1152921504606846976, (1219849636915 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state127, box127⟩

end ABCFlow.Leg2Tangent.Q3
