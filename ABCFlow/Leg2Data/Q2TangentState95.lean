/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-151522185443 : ℚ) / 288230376151711744, (606088745211 : ℚ) / 1152921504606846976⟩, ⟨(-69573439915 : ℚ) / 1152921504606846976, (69573439903 : ℚ) / 1152921504606846976⟩, ⟨(-6461494403 : ℚ) / 144115188075855872, (51691955231 : ℚ) / 1152921504606846976⟩], ![⟨(-661290610155 : ℚ) / 144115188075855872, (5290324881053 : ℚ) / 1152921504606846976⟩, ⟨(-285069724439 : ℚ) / 576460752303423488, (570139448885 : ℚ) / 1152921504606846976⟩, ⟨(-417642837453 : ℚ) / 1152921504606846976, (417642837449 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state95, box95⟩

end ABCFlow.Leg2Tangent.Q2
