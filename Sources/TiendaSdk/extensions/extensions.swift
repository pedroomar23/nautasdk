//
//  extensions.swift
//
//  Copyright (c) 2026 Pedro Omar
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy
//  of this software and associated documentation files (the "Software"), to deal
//  in the Software without restriction, including without limitation the rights
//  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
//  copies of the Software, and to permit persons to whom the Software is
//  furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in
//  all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
//  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
//  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
//  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
//  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
//  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
//  THE SOFTWARE.
//

import Foundation

// MARK: - Banner

extension Banner: CustomStringConvertible {
    /// - Parameters
    public var description: String {
        return "bannerTop: \(bannerTop), ppb: \(ppb), bannerIntermedio: \(bannerIntermedio), oportunidades: \(oportunidades)"
    }
}

// MARK: - Carrito

extension Carrito: CustomStringConvertible {
    /// - Parameters
    public var description: String {
        return "id_carrito: \(id_carrito), ecrm: \(ecrm), totalECRM: \(totalECRM), ema: \(ema), totalEMA: \(totalEMA), gesNauta: \(gesNauta), totalGESNAUTA: \(totalGESNAUTA), disponible: \(disponible)"
    }
}

// MARK: - Ordenes

extension Ordenes: CustomStringConvertible {
    /// - Parameters
    public var description: String {
        return "ordenes: \(ordenes)"
    }
}

// MARK: - Pagar Factura

extension PagarFactura: CustomStringConvertible {
    /// - Parameters
    public var description: String {
        return "totalAPagar: \(totalAPagar), periodoConsumo: \(periodoConsumo), expiracion: \(expiracion), numeroFactura: \(numeroFactura), telefono: \(telefono), nombreCliente: \(nombreCliente), idEstadoCuenta: \(idEstadoCuenta), oficina: \(oficina)"
    }
}

// MARK: - Pagos



// MARK: - Perfil

extension Perfil: CustomStringConvertible {
    /// - Parameters
    public var description: String {
        return "usuario: \(usuario), beneficiarios: \(beneficiarios), servicios: \(servicios), municipios: \(municipios)"
    }
}
