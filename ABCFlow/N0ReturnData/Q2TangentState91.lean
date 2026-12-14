/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-475322812737 : ℚ) / 1152921504606846976, (475322809869 : ℚ) / 1152921504606846976⟩, ⟨(-2458591857 : ℚ) / 36028797018963968, (2458591857 : ℚ) / 36028797018963968⟩, ⟨(-5748697967 : ℚ) / 144115188075855872, (5748697967 : ℚ) / 144115188075855872⟩], ![⟨(-3839637733085 : ℚ) / 1152921504606846976, (3839637734159 : ℚ) / 1152921504606846976⟩, ⟨(-607056567709 : ℚ) / 1152921504606846976, (75882070963 : ℚ) / 144115188075855872⟩, ⟨(-176674633237 : ℚ) / 576460752303423488, (176674633239 : ℚ) / 576460752303423488⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state91, box91⟩

end ABCFlow.N0ReturnTangent.Q2
