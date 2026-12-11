import Eleicoes2026.Nucleo.Totalizacao
import Eleicoes2026.Dados.Governador.AC
import Eleicoes2026.Dados.Zonas.Governador.AC
import Eleicoes2026.Dados.Governador.AL
import Eleicoes2026.Dados.Zonas.Governador.AL
import Eleicoes2026.Dados.Governador.AM
import Eleicoes2026.Dados.Zonas.Governador.AM
import Eleicoes2026.Dados.Governador.AP
import Eleicoes2026.Dados.Zonas.Governador.AP
import Eleicoes2026.Dados.Governador.BA
import Eleicoes2026.Dados.Zonas.Governador.BA
import Eleicoes2026.Dados.Governador.CE
import Eleicoes2026.Dados.Zonas.Governador.CE
import Eleicoes2026.Dados.Governador.DF
import Eleicoes2026.Dados.Zonas.Governador.DF
import Eleicoes2026.Dados.Governador.ES
import Eleicoes2026.Dados.Zonas.Governador.ES
import Eleicoes2026.Dados.Governador.GO
import Eleicoes2026.Dados.Zonas.Governador.GO
import Eleicoes2026.Dados.Governador.MA
import Eleicoes2026.Dados.Zonas.Governador.MA
import Eleicoes2026.Dados.Governador.MG
import Eleicoes2026.Dados.Zonas.Governador.MG
import Eleicoes2026.Dados.Governador.MS
import Eleicoes2026.Dados.Zonas.Governador.MS
import Eleicoes2026.Dados.Governador.MT
import Eleicoes2026.Dados.Zonas.Governador.MT
import Eleicoes2026.Dados.Governador.PA
import Eleicoes2026.Dados.Zonas.Governador.PA
import Eleicoes2026.Dados.Governador.PB
import Eleicoes2026.Dados.Zonas.Governador.PB
import Eleicoes2026.Dados.Governador.PE
import Eleicoes2026.Dados.Zonas.Governador.PE
import Eleicoes2026.Dados.Governador.PI
import Eleicoes2026.Dados.Zonas.Governador.PI
import Eleicoes2026.Dados.Governador.PR
import Eleicoes2026.Dados.Zonas.Governador.PR
import Eleicoes2026.Dados.Governador.RJ
import Eleicoes2026.Dados.Zonas.Governador.RJ
import Eleicoes2026.Dados.Governador.RN
import Eleicoes2026.Dados.Zonas.Governador.RN
import Eleicoes2026.Dados.Governador.RO
import Eleicoes2026.Dados.Zonas.Governador.RO
import Eleicoes2026.Dados.Governador.RR
import Eleicoes2026.Dados.Zonas.Governador.RR
import Eleicoes2026.Dados.Governador.RS
import Eleicoes2026.Dados.Zonas.Governador.RS
import Eleicoes2026.Dados.Governador.SC
import Eleicoes2026.Dados.Zonas.Governador.SC
import Eleicoes2026.Dados.Governador.SE
import Eleicoes2026.Dados.Zonas.Governador.SE
import Eleicoes2026.Dados.Governador.SP
import Eleicoes2026.Dados.Zonas.Governador.SP
import Eleicoes2026.Dados.Governador.TO
import Eleicoes2026.Dados.Zonas.Governador.TO

/-!
# Totalização das eleições de governador de 2026

Para cada unidade da Federação, o kernel do Lean confere que o total de cada candidato usado em
`Eleicoes2026.Governadores` é a soma dos seus votos nominais válidos em cada município e zona, sem parcela
repetida e sem candidato fora da lista. Onde não houve segundo turno, confere também que não há parcela
de segundo turno.
-/

namespace Eleicoes2026.Totalizacao.Governadores

open Eleicoes2026.Dados

theorem AC : ConfereTotalizacaoTurnos [Zonas.Governador.AC.turno1] [Zonas.Governador.AC.turno2]
    Governador.AC.turno1 Governador.AC.segundoTurno := by decide +kernel
theorem AL : ConfereTotalizacaoTurnos [Zonas.Governador.AL.turno1] [Zonas.Governador.AL.turno2]
    Governador.AL.turno1 Governador.AL.segundoTurno := by decide +kernel
theorem AM : ConfereTotalizacaoTurnos [Zonas.Governador.AM.turno1] [Zonas.Governador.AM.turno2]
    Governador.AM.turno1 Governador.AM.segundoTurno := by decide +kernel
theorem AP : ConfereTotalizacaoTurnos [Zonas.Governador.AP.turno1] [Zonas.Governador.AP.turno2]
    Governador.AP.turno1 Governador.AP.segundoTurno := by decide +kernel
theorem BA : ConfereTotalizacaoTurnos [Zonas.Governador.BA.turno1] [Zonas.Governador.BA.turno2]
    Governador.BA.turno1 Governador.BA.segundoTurno := by decide +kernel
theorem CE : ConfereTotalizacaoTurnos [Zonas.Governador.CE.turno1] [Zonas.Governador.CE.turno2]
    Governador.CE.turno1 Governador.CE.segundoTurno := by decide +kernel
theorem DF : ConfereTotalizacaoTurnos [Zonas.Governador.DF.turno1] [Zonas.Governador.DF.turno2]
    Governador.DF.turno1 Governador.DF.segundoTurno := by decide +kernel
theorem ES : ConfereTotalizacaoTurnos [Zonas.Governador.ES.turno1] [Zonas.Governador.ES.turno2]
    Governador.ES.turno1 Governador.ES.segundoTurno := by decide +kernel
theorem GO : ConfereTotalizacaoTurnos [Zonas.Governador.GO.turno1] [Zonas.Governador.GO.turno2]
    Governador.GO.turno1 Governador.GO.segundoTurno := by decide +kernel
theorem MA : ConfereTotalizacaoTurnos [Zonas.Governador.MA.turno1] [Zonas.Governador.MA.turno2]
    Governador.MA.turno1 Governador.MA.segundoTurno := by decide +kernel
theorem MG : ConfereTotalizacaoTurnos [Zonas.Governador.MG.turno1] [Zonas.Governador.MG.turno2]
    Governador.MG.turno1 Governador.MG.segundoTurno := by decide +kernel
theorem MS : ConfereTotalizacaoTurnos [Zonas.Governador.MS.turno1] [Zonas.Governador.MS.turno2]
    Governador.MS.turno1 Governador.MS.segundoTurno := by decide +kernel
theorem MT : ConfereTotalizacaoTurnos [Zonas.Governador.MT.turno1] [Zonas.Governador.MT.turno2]
    Governador.MT.turno1 Governador.MT.segundoTurno := by decide +kernel
theorem PA : ConfereTotalizacaoTurnos [Zonas.Governador.PA.turno1] [Zonas.Governador.PA.turno2]
    Governador.PA.turno1 Governador.PA.segundoTurno := by decide +kernel
theorem PB : ConfereTotalizacaoTurnos [Zonas.Governador.PB.turno1] [Zonas.Governador.PB.turno2]
    Governador.PB.turno1 Governador.PB.segundoTurno := by decide +kernel
theorem PE : ConfereTotalizacaoTurnos [Zonas.Governador.PE.turno1] [Zonas.Governador.PE.turno2]
    Governador.PE.turno1 Governador.PE.segundoTurno := by decide +kernel
theorem PI : ConfereTotalizacaoTurnos [Zonas.Governador.PI.turno1] [Zonas.Governador.PI.turno2]
    Governador.PI.turno1 Governador.PI.segundoTurno := by decide +kernel
theorem PR : ConfereTotalizacaoTurnos [Zonas.Governador.PR.turno1] [Zonas.Governador.PR.turno2]
    Governador.PR.turno1 Governador.PR.segundoTurno := by decide +kernel
theorem RJ : ConfereTotalizacaoTurnos [Zonas.Governador.RJ.turno1] [Zonas.Governador.RJ.turno2]
    Governador.RJ.turno1 Governador.RJ.segundoTurno := by decide +kernel
theorem RN : ConfereTotalizacaoTurnos [Zonas.Governador.RN.turno1] [Zonas.Governador.RN.turno2]
    Governador.RN.turno1 Governador.RN.segundoTurno := by decide +kernel
theorem RO : ConfereTotalizacaoTurnos [Zonas.Governador.RO.turno1] [Zonas.Governador.RO.turno2]
    Governador.RO.turno1 Governador.RO.segundoTurno := by decide +kernel
theorem RR : ConfereTotalizacaoTurnos [Zonas.Governador.RR.turno1] [Zonas.Governador.RR.turno2]
    Governador.RR.turno1 Governador.RR.segundoTurno := by decide +kernel
theorem RS : ConfereTotalizacaoTurnos [Zonas.Governador.RS.turno1] [Zonas.Governador.RS.turno2]
    Governador.RS.turno1 Governador.RS.segundoTurno := by decide +kernel
theorem SC : ConfereTotalizacaoTurnos [Zonas.Governador.SC.turno1] [Zonas.Governador.SC.turno2]
    Governador.SC.turno1 Governador.SC.segundoTurno := by decide +kernel
theorem SE : ConfereTotalizacaoTurnos [Zonas.Governador.SE.turno1] [Zonas.Governador.SE.turno2]
    Governador.SE.turno1 Governador.SE.segundoTurno := by decide +kernel
theorem SP : ConfereTotalizacaoTurnos [Zonas.Governador.SP.turno1] [Zonas.Governador.SP.turno2]
    Governador.SP.turno1 Governador.SP.segundoTurno := by decide +kernel
theorem TO : ConfereTotalizacaoTurnos [Zonas.Governador.TO.turno1] [Zonas.Governador.TO.turno2]
    Governador.TO.turno1 Governador.TO.segundoTurno := by decide +kernel

end Eleicoes2026.Totalizacao.Governadores
