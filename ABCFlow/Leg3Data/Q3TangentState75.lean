/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-31354994157 : ℚ) / 1152921504606846976, (3919374307 : ℚ) / 144115188075855872⟩, ⟨(-15075004597 : ℚ) / 576460752303423488, (30150009201 : ℚ) / 1152921504606846976⟩, ⟨(-7218196835 : ℚ) / 288230376151711744, (28872787333 : ℚ) / 1152921504606846976⟩], ![⟨(-161667123707 : ℚ) / 576460752303423488, (323334246687 : ℚ) / 1152921504606846976⟩, ⟨(-136118837667 : ℚ) / 576460752303423488, (136118837657 : ℚ) / 576460752303423488⟩, ⟨(-259173370293 : ℚ) / 1152921504606846976, (259173370281 : ℚ) / 1152921504606846976⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state75, box75⟩

end ABCFlow.Leg3Tangent.Q3
