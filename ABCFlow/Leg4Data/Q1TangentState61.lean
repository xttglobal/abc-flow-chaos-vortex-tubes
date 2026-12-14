/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State61
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box61 : Fin 2 → JetChecker.Box := ![![⟨(-5301631665 : ℚ) / 1152921504606846976, (2650817373 : ℚ) / 576460752303423488⟩, ⟨(-2716041301 : ℚ) / 1152921504606846976, (2716041309 : ℚ) / 1152921504606846976⟩, ⟨(-1409687275 : ℚ) / 576460752303423488, (1409687275 : ℚ) / 576460752303423488⟩], ![⟨(-192716841903 : ℚ) / 1152921504606846976, (192716837963 : ℚ) / 1152921504606846976⟩, ⟨(-13742984559 : ℚ) / 576460752303423488, (13742984555 : ℚ) / 576460752303423488⟩, ⟨(-7014827601 : ℚ) / 288230376151711744, (7014827601 : ℚ) / 288230376151711744⟩]]

def state61 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state61, box61⟩

end ABCFlow.Leg4Tangent.Q1
