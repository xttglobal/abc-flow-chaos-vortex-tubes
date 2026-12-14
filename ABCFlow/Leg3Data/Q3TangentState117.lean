/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-242512842459 : ℚ) / 288230376151711744, (970051370237 : ℚ) / 1152921504606846976⟩, ⟨(-689232190345 : ℚ) / 1152921504606846976, (689232190313 : ℚ) / 1152921504606846976⟩, ⟨(-292268995543 : ℚ) / 1152921504606846976, (73067248879 : ℚ) / 288230376151711744⟩], ![⟨(-7422385988901 : ℚ) / 1152921504606846976, (7422385988015 : ℚ) / 1152921504606846976⟩, ⟨(-637834869073 : ℚ) / 144115188075855872, (5102678952539 : ℚ) / 1152921504606846976⟩, ⟨(-265683455789 : ℚ) / 144115188075855872, (1062733823133 : ℚ) / 576460752303423488⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state117, box117⟩

end ABCFlow.Leg3Tangent.Q3
