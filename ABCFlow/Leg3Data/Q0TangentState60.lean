/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4341640803 : ℚ) / 1152921504606846976, (2170820127 : ℚ) / 576460752303423488⟩, ⟨(-1096404335 : ℚ) / 576460752303423488, (2192808665 : ℚ) / 1152921504606846976⟩, ⟨(-2274471443 : ℚ) / 1152921504606846976, (2274471445 : ℚ) / 1152921504606846976⟩], ![⟨(-40586961301 : ℚ) / 288230376151711744, (162347847087 : ℚ) / 1152921504606846976⟩, ⟨(-23874972233 : ℚ) / 1152921504606846976, (11937486121 : ℚ) / 576460752303423488⟩, ⟨(-759032521 : ℚ) / 36028797018963968, (24289040673 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state60, box60⟩

end ABCFlow.Leg3Tangent.Q0
