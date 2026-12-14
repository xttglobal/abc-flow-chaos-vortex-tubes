/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State78
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box78 : Fin 2 → JetChecker.Box := ![![⟨(-54808161263 : ℚ) / 1152921504606846976, (27404080653 : ℚ) / 576460752303423488⟩, ⟨(-37318095203 : ℚ) / 1152921504606846976, (37318095203 : ℚ) / 1152921504606846976⟩, ⟨(-47263081745 : ℚ) / 1152921504606846976, (47263081749 : ℚ) / 1152921504606846976⟩], ![⟨(-123746173855 : ℚ) / 288230376151711744, (247492347763 : ℚ) / 576460752303423488⟩, ⟨(-19161358683 : ℚ) / 72057594037927936, (153290869467 : ℚ) / 576460752303423488⟩, ⟨(-386386932481 : ℚ) / 1152921504606846976, (386386932475 : ℚ) / 1152921504606846976⟩]]

def state78 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state78, box78⟩

end ABCFlow.Leg4Tangent.Q2
