/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State165
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box165 : Fin 2 → JetChecker.Box := ![![⟨(-332631327041 : ℚ) / 144115188075855872, (1330525311219 : ℚ) / 576460752303423488⟩, ⟨(-461424751973 : ℚ) / 576460752303423488, (461424752019 : ℚ) / 576460752303423488⟩, ⟨(-94357717847 : ℚ) / 288230376151711744, (377430871393 : ℚ) / 1152921504606846976⟩], ![⟨(-26195242544855 : ℚ) / 1152921504606846976, (6548810635945 : ℚ) / 288230376151711744⟩, ⟨(-2491746345101 : ℚ) / 576460752303423488, (2491746345097 : ℚ) / 576460752303423488⟩, ⟨(-14628956109 : ℚ) / 9007199254740992, (1872506381951 : ℚ) / 1152921504606846976⟩]]

def state165 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state165, box165⟩

end ABCFlow.Leg6Tangent.Q0
