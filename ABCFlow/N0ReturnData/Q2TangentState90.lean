/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-421547122463 : ℚ) / 1152921504606846976, (105386779973 : ℚ) / 288230376151711744⟩, ⟨(-38547028911 : ℚ) / 576460752303423488, (77094057821 : ℚ) / 1152921504606846976⟩, ⟨(-22860848081 : ℚ) / 576460752303423488, (45721696161 : ℚ) / 1152921504606846976⟩], ![⟨(-1703769622421 : ℚ) / 576460752303423488, (851884811451 : ℚ) / 288230376151711744⟩, ⟨(-595777517139 : ℚ) / 1152921504606846976, (297888758567 : ℚ) / 576460752303423488⟩, ⟨(-176140455063 : ℚ) / 576460752303423488, (176140455065 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state90, box90⟩

end ABCFlow.N0ReturnTangent.Q2
