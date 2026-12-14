/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State89
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box89 : Fin 2 → JetChecker.Box := ![![⟨(-292855532429 : ℚ) / 1152921504606846976, (292855531881 : ℚ) / 1152921504606846976⟩, ⟨(-62164328525 : ℚ) / 1152921504606846976, (15541082127 : ℚ) / 288230376151711744⟩, ⟨(-37737521945 : ℚ) / 1152921504606846976, (37737521957 : ℚ) / 1152921504606846976⟩], ![⟨(-684996702201 : ℚ) / 288230376151711744, (342498351347 : ℚ) / 144115188075855872⟩, ⟨(-277082449325 : ℚ) / 576460752303423488, (138541224663 : ℚ) / 288230376151711744⟩, ⟨(-83931726731 : ℚ) / 288230376151711744, (335726906923 : ℚ) / 1152921504606846976⟩]]

def state89 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state89, box89⟩

end ABCFlow.Leg3Tangent.Q0
