import Eleicoes2026.Nucleo.Conferencia
import Eleicoes2026.Dados.Governador.AC
import Eleicoes2026.Dados.Governador.AL
import Eleicoes2026.Dados.Governador.AM
import Eleicoes2026.Dados.Governador.AP
import Eleicoes2026.Dados.Governador.BA
import Eleicoes2026.Dados.Governador.CE
import Eleicoes2026.Dados.Governador.DF
import Eleicoes2026.Dados.Governador.ES
import Eleicoes2026.Dados.Governador.GO
import Eleicoes2026.Dados.Governador.MA
import Eleicoes2026.Dados.Governador.MG
import Eleicoes2026.Dados.Governador.MS
import Eleicoes2026.Dados.Governador.MT
import Eleicoes2026.Dados.Governador.PA
import Eleicoes2026.Dados.Governador.PB
import Eleicoes2026.Dados.Governador.PE
import Eleicoes2026.Dados.Governador.PI
import Eleicoes2026.Dados.Governador.PR
import Eleicoes2026.Dados.Governador.RJ
import Eleicoes2026.Dados.Governador.RN
import Eleicoes2026.Dados.Governador.RO
import Eleicoes2026.Dados.Governador.RR
import Eleicoes2026.Dados.Governador.RS
import Eleicoes2026.Dados.Governador.SC
import Eleicoes2026.Dados.Governador.SE
import Eleicoes2026.Dados.Governador.SP
import Eleicoes2026.Dados.Governador.TO

/-!
# Governadores, 2026

Para cada unidade da Federação, o kernel do Lean confere que a situação de totalização publicada pelo TSE é a que a
regra dos arts. 28, 32, § 2º, e 77 da Constituição determina, dados os votos nominais válidos por candidato: eleição em
primeiro turno por maioria absoluta ou, sem ela, segundo turno entre os dois mais votados e vitória de quem obtém a
maioria dos votos válidos.

O que estes teoremas não dizem: que cada urna registrou o voto do eleitor corretamente.
-/

namespace Eleicoes2026.Governadores

open Eleicoes2026.Dados

theorem AC : ConfereMajoritario Governador.AC.turno1 Governador.AC.segundoTurno := by decide
theorem AL : ConfereMajoritario Governador.AL.turno1 Governador.AL.segundoTurno := by decide
theorem AM : ConfereMajoritario Governador.AM.turno1 Governador.AM.segundoTurno := by decide
theorem AP : ConfereMajoritario Governador.AP.turno1 Governador.AP.segundoTurno := by decide
theorem BA : ConfereMajoritario Governador.BA.turno1 Governador.BA.segundoTurno := by decide
theorem CE : ConfereMajoritario Governador.CE.turno1 Governador.CE.segundoTurno := by decide
theorem DF : ConfereMajoritario Governador.DF.turno1 Governador.DF.segundoTurno := by decide
theorem ES : ConfereMajoritario Governador.ES.turno1 Governador.ES.segundoTurno := by decide
theorem GO : ConfereMajoritario Governador.GO.turno1 Governador.GO.segundoTurno := by decide
theorem MA : ConfereMajoritario Governador.MA.turno1 Governador.MA.segundoTurno := by decide
theorem MG : ConfereMajoritario Governador.MG.turno1 Governador.MG.segundoTurno := by decide
theorem MS : ConfereMajoritario Governador.MS.turno1 Governador.MS.segundoTurno := by decide
theorem MT : ConfereMajoritario Governador.MT.turno1 Governador.MT.segundoTurno := by decide
theorem PA : ConfereMajoritario Governador.PA.turno1 Governador.PA.segundoTurno := by decide
theorem PB : ConfereMajoritario Governador.PB.turno1 Governador.PB.segundoTurno := by decide
theorem PE : ConfereMajoritario Governador.PE.turno1 Governador.PE.segundoTurno := by decide
theorem PI : ConfereMajoritario Governador.PI.turno1 Governador.PI.segundoTurno := by decide
theorem PR : ConfereMajoritario Governador.PR.turno1 Governador.PR.segundoTurno := by decide
theorem RJ : ConfereMajoritario Governador.RJ.turno1 Governador.RJ.segundoTurno := by decide
theorem RN : ConfereMajoritario Governador.RN.turno1 Governador.RN.segundoTurno := by decide
theorem RO : ConfereMajoritario Governador.RO.turno1 Governador.RO.segundoTurno := by decide
theorem RR : ConfereMajoritario Governador.RR.turno1 Governador.RR.segundoTurno := by decide
theorem RS : ConfereMajoritario Governador.RS.turno1 Governador.RS.segundoTurno := by decide
theorem SC : ConfereMajoritario Governador.SC.turno1 Governador.SC.segundoTurno := by decide
theorem SE : ConfereMajoritario Governador.SE.turno1 Governador.SE.segundoTurno := by decide
theorem SP : ConfereMajoritario Governador.SP.turno1 Governador.SP.segundoTurno := by decide
theorem TO : ConfereMajoritario Governador.TO.turno1 Governador.TO.segundoTurno := by decide

end Eleicoes2026.Governadores
