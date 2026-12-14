/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State46
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box46 : Fin 2 → JetChecker.Box := ![![⟨(-5147557 : ℚ) / 36028797018963968, (164721651 : ℚ) / 1152921504606846976⟩, ⟨(-263867 : ℚ) / 9007199254740992, (4221871 : ℚ) / 144115188075855872⟩, ⟨(-26639561 : ℚ) / 1152921504606846976, (26639563 : ℚ) / 1152921504606846976⟩], ![⟨(-9080726403 : ℚ) / 576460752303423488, (9080726341 : ℚ) / 576460752303423488⟩, ⟨(-1462420239 : ℚ) / 1152921504606846976, (731210117 : ℚ) / 576460752303423488⟩, ⟨(-707698547 : ℚ) / 1152921504606846976, (176924637 : ℚ) / 288230376151711744⟩]]

def state46 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state46, box46⟩

end ABCFlow.Leg2Tangent.Q1
