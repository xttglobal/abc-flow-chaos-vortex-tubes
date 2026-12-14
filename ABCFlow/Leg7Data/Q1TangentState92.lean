/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-335715856003 : ℚ) / 576460752303423488, (20982240801 : ℚ) / 36028797018963968⟩, ⟨(-56327404079 : ℚ) / 576460752303423488, (56327404081 : ℚ) / 576460752303423488⟩, ⟨(-63652935849 : ℚ) / 1152921504606846976, (31826467921 : ℚ) / 576460752303423488⟩], ![⟨(-2658556585393 : ℚ) / 576460752303423488, (5317113171477 : ℚ) / 1152921504606846976⟩, ⟨(-855338261103 : ℚ) / 1152921504606846976, (106917282637 : ℚ) / 144115188075855872⟩, ⟨(-120278936059 : ℚ) / 288230376151711744, (481115744239 : ℚ) / 1152921504606846976⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state92, box92⟩

end ABCFlow.Leg7Tangent.Q1
