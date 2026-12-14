/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State41
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-27822793 : ℚ) / 576460752303423488, (55645509 : ℚ) / 1152921504606846976⟩, ⟨(-7056871 : ℚ) / 576460752303423488, (14113731 : ℚ) / 1152921504606846976⟩, ⟨(-4153317 : ℚ) / 576460752303423488, (4153317 : ℚ) / 576460752303423488⟩], ![⟨(-7748859269 : ℚ) / 1152921504606846976, (3874429607 : ℚ) / 576460752303423488⟩, ⟨(-74838489 : ℚ) / 72057594037927936, (299353955 : ℚ) / 288230376151711744⟩, ⟨(-412326525 : ℚ) / 1152921504606846976, (206163263 : ℚ) / 576460752303423488⟩]]

def state41 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state41, box41⟩

end ABCFlow.Leg2Tangent.Q1
