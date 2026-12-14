/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-234999780871 : ℚ) / 576460752303423488, (234999782495 : ℚ) / 576460752303423488⟩, ⟨(-133628909039 : ℚ) / 576460752303423488, (267257818085 : ℚ) / 1152921504606846976⟩, ⟨(-132776226223 : ℚ) / 1152921504606846976, (66388113113 : ℚ) / 576460752303423488⟩], ![⟨(-3861580200249 : ℚ) / 1152921504606846976, (3861580196149 : ℚ) / 1152921504606846976⟩, ⟨(-937166620907 : ℚ) / 576460752303423488, (937166620903 : ℚ) / 576460752303423488⟩, ⟨(-219572822397 : ℚ) / 288230376151711744, (878291289589 : ℚ) / 1152921504606846976⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state107, box107⟩

end ABCFlow.Leg4Tangent.Q1
