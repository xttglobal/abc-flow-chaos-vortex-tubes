/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-12056011913 : ℚ) / 576460752303423488, (12056011587 : ℚ) / 576460752303423488⟩, ⟨(-4572950089 : ℚ) / 144115188075855872, (36583600699 : ℚ) / 1152921504606846976⟩, ⟨(-28211954051 : ℚ) / 1152921504606846976, (220405891 : ℚ) / 9007199254740992⟩], ![⟨(-57076588319 : ℚ) / 288230376151711744, (114153176531 : ℚ) / 576460752303423488⟩, ⟨(-267118030261 : ℚ) / 1152921504606846976, (133559015125 : ℚ) / 576460752303423488⟩, ⟨(-25585822229 : ℚ) / 144115188075855872, (204686577827 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state72, box72⟩

end ABCFlow.Leg8Tangent.Q2
