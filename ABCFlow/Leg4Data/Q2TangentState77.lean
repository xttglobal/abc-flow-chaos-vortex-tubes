/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-45479494315 : ℚ) / 1152921504606846976, (45479494359 : ℚ) / 1152921504606846976⟩, ⟨(-37647987499 : ℚ) / 1152921504606846976, (18823993749 : ℚ) / 576460752303423488⟩, ⟨(-20564833153 : ℚ) / 576460752303423488, (41129666309 : ℚ) / 1152921504606846976⟩], ![⟨(-209838089939 : ℚ) / 576460752303423488, (419676179987 : ℚ) / 1152921504606846976⟩, ⟨(-77383739899 : ℚ) / 288230376151711744, (77383739901 : ℚ) / 288230376151711744⟩, ⟨(-336311711011 : ℚ) / 1152921504606846976, (336311711005 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state77, box77⟩

end ABCFlow.Leg4Tangent.Q2
