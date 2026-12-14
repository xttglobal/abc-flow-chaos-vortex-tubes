/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State98
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box98 : Fin 2 → JetChecker.Box := ![![⟨(-641744947813 : ℚ) / 1152921504606846976, (40109059165 : ℚ) / 72057594037927936⟩, ⟨(-41738419919 : ℚ) / 576460752303423488, (83476839831 : ℚ) / 1152921504606846976⟩, ⟨(-58215474815 : ℚ) / 1152921504606846976, (29107737409 : ℚ) / 576460752303423488⟩], ![⟨(-2776627507681 : ℚ) / 576460752303423488, (2776627508101 : ℚ) / 576460752303423488⟩, ⟨(-652066620123 : ℚ) / 1152921504606846976, (81508327513 : ℚ) / 144115188075855872⟩, ⟨(-439782015355 : ℚ) / 1152921504606846976, (439782015365 : ℚ) / 1152921504606846976⟩]]

def state98 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state98, box98⟩

end ABCFlow.Leg2Tangent.Q0
