/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State56
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box56 : Fin 2 → JetChecker.Box := ![![⟨(-1651744353 : ℚ) / 1152921504606846976, (103233999 : ℚ) / 72057594037927936⟩, ⟨(-629808173 : ℚ) / 1152921504606846976, (78726021 : ℚ) / 144115188075855872⟩, ⟨(-511155411 : ℚ) / 1152921504606846976, (127788853 : ℚ) / 288230376151711744⟩], ![⟨(-95841322081 : ℚ) / 1152921504606846976, (95841323347 : ℚ) / 1152921504606846976⟩, ⟨(-8030723981 : ℚ) / 1152921504606846976, (8030723993 : ℚ) / 1152921504606846976⟩, ⟨(-758614663 : ℚ) / 144115188075855872, (6068917305 : ℚ) / 1152921504606846976⟩]]

def state56 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state56, box56⟩

end ABCFlow.Leg3Tangent.Q0
