/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-16171806353 : ℚ) / 1152921504606846976, (4042951661 : ℚ) / 288230376151711744⟩, ⟨(-12699695383 : ℚ) / 576460752303423488, (25399390779 : ℚ) / 1152921504606846976⟩, ⟨(-20683545179 : ℚ) / 1152921504606846976, (10341772589 : ℚ) / 576460752303423488⟩], ![⟨(-47796601211 : ℚ) / 288230376151711744, (191186403883 : ℚ) / 1152921504606846976⟩, ⟨(-99757658075 : ℚ) / 576460752303423488, (199515316133 : ℚ) / 1152921504606846976⟩, ⟨(-161416545995 : ℚ) / 1152921504606846976, (161416545995 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state70, box70⟩

end ABCFlow.N0ReturnTangent.Q3
