/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-257704458289 : ℚ) / 288230376151711744, (1030817839019 : ℚ) / 1152921504606846976⟩, ⟨(-74136653647 : ℚ) / 576460752303423488, (74136653647 : ℚ) / 576460752303423488⟩, ⟨(-49709160641 : ℚ) / 576460752303423488, (99418321283 : ℚ) / 1152921504606846976⟩], ![⟨(-8067752768183 : ℚ) / 1152921504606846976, (8067752774407 : ℚ) / 1152921504606846976⟩, ⟨(-130188478831 : ℚ) / 144115188075855872, (1041507830631 : ℚ) / 1152921504606846976⟩, ⟨(-334623514539 : ℚ) / 576460752303423488, (334623514545 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state100, box100⟩

end ABCFlow.Leg7Tangent.Q2
