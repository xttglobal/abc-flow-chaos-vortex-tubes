/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-370873452385 : ℚ) / 1152921504606846976, (370873451007 : ℚ) / 1152921504606846976⟩, ⟨(-8475928645 : ℚ) / 144115188075855872, (2118982161 : ℚ) / 36028797018963968⟩, ⟨(-40230314593 : ℚ) / 1152921504606846976, (10057578649 : ℚ) / 288230376151711744⟩], ![⟨(-3247721740799 : ℚ) / 1152921504606846976, (1623860869917 : ℚ) / 576460752303423488⟩, ⟨(-141643085691 : ℚ) / 288230376151711744, (566572342751 : ℚ) / 1152921504606846976⟩, ⟨(-335107010253 : ℚ) / 1152921504606846976, (335107010257 : ℚ) / 1152921504606846976⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state90, box90⟩

end ABCFlow.Leg2Tangent.Q1
