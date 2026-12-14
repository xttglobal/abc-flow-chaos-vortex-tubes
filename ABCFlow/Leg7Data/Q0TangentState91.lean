/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-592211878199 : ℚ) / 1152921504606846976, (296105937375 : ℚ) / 576460752303423488⟩, ⟨(-3420498941 : ℚ) / 36028797018963968, (54727983055 : ℚ) / 576460752303423488⟩, ⟨(-62958385523 : ℚ) / 1152921504606846976, (3934899095 : ℚ) / 72057594037927936⟩], ![⟨(-4687118940141 : ℚ) / 1152921504606846976, (73236233443 : ℚ) / 18014398509481984⟩, ⟨(-831161590487 : ℚ) / 1152921504606846976, (831161590469 : ℚ) / 1152921504606846976⟩, ⟨(-59572975791 : ℚ) / 144115188075855872, (238291903169 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state91, box91⟩

end ABCFlow.Leg7Tangent.Q0
