/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-917937624009 : ℚ) / 1152921504606846976, (458968811477 : ℚ) / 576460752303423488⟩, ⟨(-57067236029 : ℚ) / 576460752303423488, (891675563 : ℚ) / 9007199254740992⟩, ⟨(-76668953985 : ℚ) / 1152921504606846976, (76668953983 : ℚ) / 1152921504606846976⟩], ![⟨(-3635331151609 : ℚ) / 576460752303423488, (3635331153505 : ℚ) / 576460752303423488⟩, ⟨(-429871345765 : ℚ) / 576460752303423488, (429871345757 : ℚ) / 576460752303423488⟩, ⟨(-571128031689 : ℚ) / 1152921504606846976, (571128031703 : ℚ) / 1152921504606846976⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state95, box95⟩

end ABCFlow.Leg7Tangent.Q3
