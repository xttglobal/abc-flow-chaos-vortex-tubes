/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-15159602113 : ℚ) / 1152921504606846976, (15159601489 : ℚ) / 1152921504606846976⟩, ⟨(-6318924837 : ℚ) / 576460752303423488, (6318924837 : ℚ) / 576460752303423488⟩, ⟨(-758954141 : ℚ) / 72057594037927936, (6071633127 : ℚ) / 576460752303423488⟩], ![⟨(-276262326635 : ℚ) / 1152921504606846976, (276262328843 : ℚ) / 1152921504606846976⟩, ⟨(-103201757345 : ℚ) / 1152921504606846976, (103201757351 : ℚ) / 1152921504606846976⟩, ⟨(-98580476501 : ℚ) / 1152921504606846976, (12322559563 : ℚ) / 144115188075855872⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state65, box65⟩

end ABCFlow.Leg7Tangent.Q3
