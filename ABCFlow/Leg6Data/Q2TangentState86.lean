/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-5426537723 : ℚ) / 1152921504606846976, (5426537683 : ℚ) / 1152921504606846976⟩, ⟨(-5035900989 : ℚ) / 1152921504606846976, (5035901051 : ℚ) / 1152921504606846976⟩, ⟨(-584463325 : ℚ) / 576460752303423488, (584463315 : ℚ) / 576460752303423488⟩], ![⟨(-101448871005 : ℚ) / 1152921504606846976, (3170277219 : ℚ) / 36028797018963968⟩, ⟨(-80441831059 : ℚ) / 1152921504606846976, (80441831089 : ℚ) / 1152921504606846976⟩, ⟨(-18703243673 : ℚ) / 1152921504606846976, (4675810915 : ℚ) / 288230376151711744⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state86, box86⟩

end ABCFlow.Leg6Tangent.Q2
