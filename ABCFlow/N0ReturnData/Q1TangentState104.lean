/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-482546370551 : ℚ) / 1152921504606846976, (241273185837 : ℚ) / 576460752303423488⟩, ⟨(-233038044561 : ℚ) / 1152921504606846976, (29129755573 : ℚ) / 144115188075855872⟩, ⟨(-52274877475 : ℚ) / 576460752303423488, (52274877471 : ℚ) / 576460752303423488⟩], ![⟨(-3770448166675 : ℚ) / 1152921504606846976, (3770448168199 : ℚ) / 1152921504606846976⟩, ⟨(-392334707097 : ℚ) / 288230376151711744, (784669414185 : ℚ) / 576460752303423488⟩, ⟨(-332098502801 : ℚ) / 576460752303423488, (664197005611 : ℚ) / 1152921504606846976⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state104, box104⟩

end ABCFlow.N0ReturnTangent.Q1
