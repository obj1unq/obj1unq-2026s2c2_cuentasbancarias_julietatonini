object casa {

    var cuentaBancaria = cuentaCorriente

    var gastosTotales = 0


    method gastar(monto){
        cuentaBancaria.extraer(monto) 
        gastosTotales = gastosTotales + monto 
    }

    method gastosTotales(){
        return gastosTotales
    }

    method cambioMes(){
        gastosTotales = 0
    }
}





object cuentaCorriente {

    var saldo = 0


    method saldo(){
        return saldo
    }

    method extraer(monto){
        saldo = saldo - monto
    }

    method depositar(monto){
        saldo = saldo + monto 
    }
}




object cuentaMantenimiento {

    var saldo = 0


    method saldo(){
        return saldo
    }

    method extraer(monto){
        saldo = saldo - monto
    }

    method depositar(monto, costoOperacion){
        self.validarDeposito(monto, costoOperacion)
        saldo = saldo + monto + costoOperacion
    }

    method validarDeposito(monto, costoOperacion){
        if (monto <= costoOperacion) {
            self.error("No se puede depositar")
        }
    }
}














