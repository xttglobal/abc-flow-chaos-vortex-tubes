/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State155
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box155 : Fin 2 → JetChecker.Box := ![![⟨(-3867640290525 : ℚ) / 1152921504606846976, (3867640300117 : ℚ) / 1152921504606846976⟩, ⟨(-308416955773 : ℚ) / 1152921504606846976, (308416955837 : ℚ) / 1152921504606846976⟩, ⟨(-23530911293 : ℚ) / 144115188075855872, (188247290351 : ℚ) / 1152921504606846976⟩], ![⟨(-9924036565955 : ℚ) / 288230376151711744, (19848073131065 : ℚ) / 576460752303423488⟩, ⟨(-1909035110873 : ℚ) / 1152921504606846976, (477258777717 : ℚ) / 288230376151711744⟩, ⟨(-137075272447 : ℚ) / 144115188075855872, (274150544893 : ℚ) / 288230376151711744⟩]]

def state155 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state155, box155⟩

end ABCFlow.Leg6Tangent.Q0
