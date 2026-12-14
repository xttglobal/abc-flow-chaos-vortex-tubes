/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-514852245611 : ℚ) / 1152921504606846976, (514852244635 : ℚ) / 1152921504606846976⟩, ⟨(-34583682009 : ℚ) / 576460752303423488, (34583682003 : ℚ) / 576460752303423488⟩, ⟨(-44212790765 : ℚ) / 1152921504606846976, (44212790767 : ℚ) / 1152921504606846976⟩], ![⟨(-4494323864783 : ℚ) / 1152921504606846976, (561790483185 : ℚ) / 144115188075855872⟩, ⟨(-71626678289 : ℚ) / 144115188075855872, (573013426293 : ℚ) / 1152921504606846976⟩, ⟨(-90822577973 : ℚ) / 288230376151711744, (363290311903 : ℚ) / 1152921504606846976⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state93, box93⟩

end ABCFlow.Leg2Tangent.Q0
