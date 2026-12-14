/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State152
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box152 : Fin 2 → JetChecker.Box := ![![⟨(-2923339979223 : ℚ) / 1152921504606846976, (2923339986585 : ℚ) / 1152921504606846976⟩, ⟨(-146115592885 : ℚ) / 576460752303423488, (146115592921 : ℚ) / 576460752303423488⟩, ⟨(-138866874829 : ℚ) / 1152921504606846976, (34716718709 : ℚ) / 288230376151711744⟩], ![⟨(-15114155283031 : ℚ) / 576460752303423488, (30228310564765 : ℚ) / 1152921504606846976⟩, ⟨(-464857059543 : ℚ) / 288230376151711744, (1859428238169 : ℚ) / 1152921504606846976⟩, ⟨(-841459097701 : ℚ) / 1152921504606846976, (420729548849 : ℚ) / 576460752303423488⟩]]

def state152 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state152, box152⟩

end ABCFlow.Leg6Tangent.Q0
