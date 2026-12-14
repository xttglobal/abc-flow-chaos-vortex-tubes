/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-405577656007 : ℚ) / 1152921504606846976, (25348603509 : ℚ) / 72057594037927936⟩, ⟨(-162455787775 : ℚ) / 576460752303423488, (40613946943 : ℚ) / 144115188075855872⟩, ⟨(-248781029465 : ℚ) / 1152921504606846976, (124390514735 : ℚ) / 576460752303423488⟩], ![⟨(-2875805253721 : ℚ) / 1152921504606846976, (2875805254625 : ℚ) / 1152921504606846976⟩, ⟨(-2015217447443 : ℚ) / 1152921504606846976, (2015217447413 : ℚ) / 1152921504606846976⟩, ⟨(-1460578559145 : ℚ) / 1152921504606846976, (730289279579 : ℚ) / 576460752303423488⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state108, box108⟩

end ABCFlow.Leg8Tangent.Q1
