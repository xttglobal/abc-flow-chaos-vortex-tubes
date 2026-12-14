/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-8714071229 : ℚ) / 576460752303423488, (8714070435 : ℚ) / 576460752303423488⟩, ⟨(-28554881359 : ℚ) / 1152921504606846976, (28554881343 : ℚ) / 1152921504606846976⟩, ⟨(-11524198417 : ℚ) / 576460752303423488, (23048396831 : ℚ) / 1152921504606846976⟩], ![⟨(-214306184521 : ℚ) / 1152921504606846976, (214306185561 : ℚ) / 1152921504606846976⟩, ⟨(-236162401735 : ℚ) / 1152921504606846976, (118081200869 : ℚ) / 576460752303423488⟩, ⟨(-189376726073 : ℚ) / 1152921504606846976, (23672090759 : ℚ) / 144115188075855872⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state72, box72⟩

end ABCFlow.Leg4Tangent.Q3
