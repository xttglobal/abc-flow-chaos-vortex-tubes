/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State157
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box157 : Fin 2 → JetChecker.Box := ![![⟨(-4272738167147 : ℚ) / 1152921504606846976, (4272738176769 : ℚ) / 1152921504606846976⟩, ⟨(-85563307031 : ℚ) / 288230376151711744, (85563307045 : ℚ) / 288230376151711744⟩, ⟨(-28815917353 : ℚ) / 144115188075855872, (230527338833 : ℚ) / 1152921504606846976⟩], ![⟨(-5456350129405 : ℚ) / 144115188075855872, (5456350128159 : ℚ) / 144115188075855872⟩, ⟨(-2064732376881 : ℚ) / 1152921504606846976, (129045773553 : ℚ) / 72057594037927936⟩, ⟨(-1302977853051 : ℚ) / 1152921504606846976, (162872231631 : ℚ) / 144115188075855872⟩]]

def state157 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state157, box157⟩

end ABCFlow.Leg6Tangent.Q1
