/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-571316425241 : ℚ) / 144115188075855872, (1142632849925 : ℚ) / 288230376151711744⟩, ⟨(-593392256833 : ℚ) / 1152921504606846976, (593392256831 : ℚ) / 1152921504606846976⟩, ⟨(-80876376211 : ℚ) / 576460752303423488, (161752752423 : ℚ) / 1152921504606846976⟩], ![⟨(-4290371992617 : ℚ) / 144115188075855872, (17161487970609 : ℚ) / 576460752303423488⟩, ⟨(-1091453637009 : ℚ) / 288230376151711744, (68215852313 : ℚ) / 18014398509481984⟩, ⟨(-1170616158431 : ℚ) / 1152921504606846976, (1170616158431 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state127, box127⟩

end ABCFlow.Leg3Tangent.Q2
