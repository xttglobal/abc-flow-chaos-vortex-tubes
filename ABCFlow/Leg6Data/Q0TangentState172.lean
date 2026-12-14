/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State172
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box172 : Fin 2 → JetChecker.Box := ![![⟨(-205518097275 : ℚ) / 144115188075855872, (822072390471 : ℚ) / 576460752303423488⟩, ⟨(-631700793539 : ℚ) / 576460752303423488, (631700793585 : ℚ) / 576460752303423488⟩, ⟨(-1391649823733 : ℚ) / 1152921504606846976, (173956227969 : ℚ) / 144115188075855872⟩], ![⟨(-6999392225095 : ℚ) / 576460752303423488, (6999392224855 : ℚ) / 576460752303423488⟩, ⟨(-1658505992195 : ℚ) / 288230376151711744, (6634023968773 : ℚ) / 1152921504606846976⟩, ⟨(-3416922835807 : ℚ) / 576460752303423488, (1708461417903 : ℚ) / 288230376151711744⟩]]

def state172 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state172, box172⟩

end ABCFlow.Leg6Tangent.Q0
