/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-594010388495 : ℚ) / 1152921504606846976, (37125649451 : ℚ) / 72057594037927936⟩, ⟨(-75940123851 : ℚ) / 1152921504606846976, (75940123849 : ℚ) / 1152921504606846976⟩, ⟨(-53278762221 : ℚ) / 1152921504606846976, (53278762227 : ℚ) / 1152921504606846976⟩], ![⟨(-5500776676891 : ℚ) / 1152921504606846976, (2750388339851 : ℚ) / 576460752303423488⟩, ⟨(-317761459957 : ℚ) / 576460752303423488, (635522919913 : ℚ) / 1152921504606846976⟩, ⟨(-53996417193 : ℚ) / 144115188075855872, (53996417193 : ℚ) / 144115188075855872⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state98, box98⟩

end ABCFlow.Leg3Tangent.Q1
