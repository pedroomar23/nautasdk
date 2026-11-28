//
//  pedidos.swift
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

public struct Ordenes: Codable, Sendable {
    public let ordenes: [Orden]

    enum CodingKeys: String, CodingKey {
        case ordenes = "ordenes"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.ordenes = try container.decode([Orden].self, forKey: .ordenes)
    }

    public init(ordenes: [Orden]) {
        self.ordenes = ordenes
    }
}

// MARK: - Orden

public struct Orden: Codable, Sendable {
    public let idOrden: Int
    public let numeroOrden: String
    public let estado: Int
    public let fecha: String
    public let hora: String
    public let costo: Double
    public let pagosEcrm: [PagoGesnauta]
    public let pagosEma: [PagoGesnauta]
    public let pagosGesnauta: [PagoGesnauta]

    enum CodingKeys: String, CodingKey {
        case idOrden = "id_orden"
        case numeroOrden = "numero_orden"
        case estado = "estado"
        case fecha = "fecha"
        case hora = "hora"
        case costo = "costo"
        case pagosEcrm = "pagos_ecrm"
        case pagosEma = "pagos_ema"
        case pagosGesnauta = "pagos_gesnauta"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.idOrden = try container.decode(Int.self, forKey: .idOrden)
        self.numeroOrden = try container.decode(String.self, forKey: .numeroOrden)
        self.estado = try container.decode(Int.self, forKey: .estado)
        self.fecha = try container.decode(String.self, forKey: .fecha)
        self.hora = try container.decode(String.self, forKey: .hora)
        self.costo = try container.decode(Double.self, forKey: .costo)
        self.pagosEcrm = try container.decode([PagoGesnauta].self, forKey: .pagosEcrm)
        self.pagosEma = try container.decode([PagoGesnauta].self, forKey: .pagosEma)
        self.pagosGesnauta = try container.decode([PagoGesnauta].self, forKey: .pagosGesnauta)
    }

    public init(idOrden: Int, numeroOrden: String, estado: Int, fecha: String, hora: String, costo: Double, pagosEcrm: [PagoGesnauta], pagosEma: [PagoGesnauta], pagosGesnauta: [PagoGesnauta]) {
        self.idOrden = idOrden
        self.numeroOrden = numeroOrden
        self.estado = estado
        self.fecha = fecha
        self.hora = hora
        self.costo = costo
        self.pagosEcrm = pagosEcrm
        self.pagosEma = pagosEma
        self.pagosGesnauta = pagosGesnauta
    }
}

// MARK: - PagesGesnauta

public struct PagoGesnauta: Codable, Sendable {
    public let id: Int
    public let realImport: Double
    public let description: String
    public let accessLogin: String
    public let payStatusGateway: Int
    public let payStatusLocal: Int

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case realImport = "real_import"
        case description = "description"
        case accessLogin = "access_login"
        case payStatusGateway = "pay_status_gateway"
        case payStatusLocal = "pay_status_local"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.realImport = try container.decode(Double.self, forKey: .realImport)
        self.description = try container.decode(String.self, forKey: .description)
        self.accessLogin = try container.decode(String.self, forKey: .accessLogin)
        self.payStatusGateway = try container.decode(Int.self, forKey: .payStatusGateway)
        self.payStatusLocal = try container.decode(Int.self, forKey: .payStatusLocal)
    }

    public init(id: Int, realImport: Double, description: String, accessLogin: String, payStatusGateway: Int, payStatusLocal: Int) {
        self.id = id
        self.realImport = realImport
        self.description = description
        self.accessLogin = accessLogin
        self.payStatusGateway = payStatusGateway
        self.payStatusLocal = payStatusLocal
    }
}
