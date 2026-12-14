/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-114127664037 : ℚ) / 1152921504606846976, (114127663831 : ℚ) / 1152921504606846976⟩, ⟨(-28037072543 : ℚ) / 576460752303423488, (876158517 : ℚ) / 18014398509481984⟩, ⟨(-42507233651 : ℚ) / 576460752303423488, (85014467297 : ℚ) / 1152921504606846976⟩], ![⟨(-57906055577 : ℚ) / 72057594037927936, (926496889979 : ℚ) / 1152921504606846976⟩, ⟨(-107568836789 : ℚ) / 288230376151711744, (215137673579 : ℚ) / 576460752303423488⟩, ⟨(-650380497655 : ℚ) / 1152921504606846976, (650380497673 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state80, box80⟩

end ABCFlow.Leg7Tangent.Q3
