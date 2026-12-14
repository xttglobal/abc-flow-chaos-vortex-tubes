/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4364384291 : ℚ) / 1152921504606846976, (4364385161 : ℚ) / 1152921504606846976⟩, ⟨(-2206847845 : ℚ) / 1152921504606846976, (2206847849 : ℚ) / 1152921504606846976⟩, ⟨(-2283058463 : ℚ) / 1152921504606846976, (570764615 : ℚ) / 288230376151711744⟩], ![⟨(-40796851595 : ℚ) / 288230376151711744, (163187404299 : ℚ) / 1152921504606846976⟩, ⟨(-24110706979 : ℚ) / 1152921504606846976, (12055353483 : ℚ) / 576460752303423488⟩, ⟨(-24467314921 : ℚ) / 1152921504606846976, (24467314917 : ℚ) / 1152921504606846976⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state60, box60⟩

end ABCFlow.Leg3Tangent.Q3
