//
//  pagarFactura.swift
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

public struct PagarFactura: Codable, Sendable {
    public let totalAPagar: String
    public let periodoConsumo: String
    public let expiracion: String
    public let numeroFactura: String
    public let telefono: String
    public let nombreCliente: String
    public let idEstadoCuenta: String
    public let oficina: String

    enum CodingKeys: String, CodingKey {
        case totalAPagar = "total_a_pagar"
        case periodoConsumo = "perido_consumo"
        case expiracion = "expiracion"
        case numeroFactura = "numero_factura"
        case telefono = "telefono"
        case nombreCliente = "nombre_cliente"
        case idEstadoCuenta = "id_estado_cuenta"
        case oficina = "oficina"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.totalAPagar = try container.decode(String.self, forKey: .totalAPagar)
        self.periodoConsumo = try container.decode(String.self, forKey: .periodoConsumo)
        self.expiracion = try container.decode(String.self, forKey: .expiracion)
        self.numeroFactura = try container.decode(String.self, forKey: .numeroFactura)
        self.telefono = try container.decode(String.self, forKey: .telefono)
        self.nombreCliente = try container.decode(String.self, forKey: .nombreCliente)
        self.idEstadoCuenta = try container.decode(String.self, forKey: .idEstadoCuenta)
        self.oficina = try container.decode(String.self, forKey: .oficina)
    }

    public init(totalAPagar: String, periodoConsumo: String, expiracion: String, numeroFactura: String, telefono: String, nombreCliente: String, idEstadoCuenta: String, oficina: String) {
        self.totalAPagar = totalAPagar
        self.periodoConsumo = periodoConsumo
        self.expiracion = expiracion
        self.numeroFactura = numeroFactura
        self.telefono = telefono
        self.nombreCliente = nombreCliente
        self.idEstadoCuenta = idEstadoCuenta
        self.oficina = oficina
    }
}

