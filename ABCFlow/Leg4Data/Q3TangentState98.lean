/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-97756952911 : ℚ) / 144115188075855872, (391027808463 : ℚ) / 576460752303423488⟩, ⟨(-88368983605 : ℚ) / 1152921504606846976, (44184491805 : ℚ) / 576460752303423488⟩, ⟨(-33539687911 : ℚ) / 576460752303423488, (67079375819 : ℚ) / 1152921504606846976⟩], ![⟨(-6655708137745 : ℚ) / 1152921504606846976, (6655708141827 : ℚ) / 1152921504606846976⟩, ⟨(-694883880255 : ℚ) / 1152921504606846976, (173720970065 : ℚ) / 288230376151711744⟩, ⟨(-64738752561 : ℚ) / 144115188075855872, (129477505121 : ℚ) / 288230376151711744⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state98, box98⟩

end ABCFlow.Leg4Tangent.Q3
