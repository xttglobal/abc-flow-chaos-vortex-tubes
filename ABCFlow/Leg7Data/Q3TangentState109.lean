/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-256511696667 : ℚ) / 576460752303423488, (513023392879 : ℚ) / 1152921504606846976⟩, ⟨(-414310637609 : ℚ) / 1152921504606846976, (207155318809 : ℚ) / 576460752303423488⟩, ⟨(-308835674235 : ℚ) / 1152921504606846976, (308835674239 : ℚ) / 1152921504606846976⟩], ![⟨(-3843705898723 : ℚ) / 1152921504606846976, (1921852950175 : ℚ) / 576460752303423488⟩, ⟨(-1361924708079 : ℚ) / 576460752303423488, (42560147127 : ℚ) / 18014398509481984⟩, ⟨(-1921224731111 : ℚ) / 1152921504606846976, (1921224731139 : ℚ) / 1152921504606846976⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state109, box109⟩

end ABCFlow.Leg7Tangent.Q3
