/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-1169819093 : ℚ) / 288230376151711744, (2339638165 : ℚ) / 576460752303423488⟩, ⟨(-3293501879 : ℚ) / 1152921504606846976, (3293501915 : ℚ) / 1152921504606846976⟩, ⟨(-768398915 : ℚ) / 576460752303423488, (384199451 : ℚ) / 288230376151711744⟩], ![⟨(-89356246873 : ℚ) / 1152921504606846976, (89356246875 : ℚ) / 1152921504606846976⟩, ⟨(-26283445433 : ℚ) / 576460752303423488, (410678835 : ℚ) / 9007199254740992⟩, ⟨(-24549791005 : ℚ) / 1152921504606846976, (24549790989 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state83, box83⟩

end ABCFlow.Leg6Tangent.Q2
