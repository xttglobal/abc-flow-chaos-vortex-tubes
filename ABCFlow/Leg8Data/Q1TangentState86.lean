/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-139732463633 : ℚ) / 576460752303423488, (279464927401 : ℚ) / 1152921504606846976⟩, ⟨(-87133613037 : ℚ) / 1152921504606846976, (21783403259 : ℚ) / 288230376151711744⟩, ⟨(-63749671785 : ℚ) / 1152921504606846976, (63749671791 : ℚ) / 1152921504606846976⟩], ![⟨(-2110468132003 : ℚ) / 1152921504606846976, (263808516613 : ℚ) / 144115188075855872⟩, ⟨(-629477996863 : ℚ) / 1152921504606846976, (157369499211 : ℚ) / 288230376151711744⟩, ⟨(-230050502965 : ℚ) / 576460752303423488, (460101005943 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state86, box86⟩

end ABCFlow.Leg8Tangent.Q1
