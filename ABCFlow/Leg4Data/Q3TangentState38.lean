/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-195573 : ℚ) / 9007199254740992, (25033235 : ℚ) / 1152921504606846976⟩, ⟨(-8030115 : ℚ) / 1152921504606846976, (8030077 : ℚ) / 1152921504606846976⟩, ⟨(-3746303 : ℚ) / 1152921504606846976, (3746303 : ℚ) / 1152921504606846976⟩], ![⟨(-2271526425 : ℚ) / 576460752303423488, (2271526461 : ℚ) / 576460752303423488⟩, ⟨(-535710909 : ℚ) / 576460752303423488, (1071421827 : ℚ) / 1152921504606846976⟩, ⟨(-151190023 : ℚ) / 576460752303423488, (75595011 : ℚ) / 288230376151711744⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state38, box38⟩

end ABCFlow.Leg4Tangent.Q3
