holaaaaaaa

global pilotaje "C:\Users\wb647271\WBG\Colombia-Venezuela HD Team - WB Group - Education\01_ASA\fy25\INSPIRE\Evaluacion Diagnostica\Pilotaje"

use "${pilotaje}\Datos AE\Resultados\cl_fluidez_ae_final.dta", clear

gen origen = 0

replace origen = 1 

append using "C:\Users\wb647271\WBG\Colombia-Venezuela HD Team - WB Group - Education\01_ASA\fy25\INSPIRE\Antioquia\Validacion del material\Resultados tamizaje validacion\Data\estudiantes_conprueba.dta", force

replace origen = 2 if origen == .

append using "${pilotaje}\Datos Bquilla\resultados\Data\cl_fl_arreglada.dta", force

append using "${pilotaje}\Datos Bquilla\resultados\Data\cl_fl_arreglada_sep9.dta", force

replace origen = 3 if origen == .

append using "${pilotaje}\Datos Corazon de cana\Resultados\cl_fl_arreglada.dta", force

replace origen = 4 if origen == .

append using "${pilotaje}\Datos General Santander\Resultados\cl_fluidez_gs_final.dta", force

replace origen = 5 if origen == .

	label define origen 1 "Alianza Educativa" 2 "Antioquia" 3 "Barranquilla" 4 "Corazon de Cana" 5 "General Santander"
	label values origen origen
	
	save "${pilotaje}\Agregado\base_agregada.dta", replace