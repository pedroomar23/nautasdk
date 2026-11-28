//
//  pagosApi.swift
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

public struct Pagos: Codable, Sendable {
    public let idTransaccion: String
    public let idPasarela: String
    public let importe: String
    public let moneda: String
    public let fecha: String
    public let nombre: String
    public let formaPago: String
    public let url: String

    enum CodingKeys: String, CodingKey {
        case idTransaccion = "id_transaccion"
        case idPasarela = "id_pasarela"
        case importe = "importe"
        case moneda = "moneda"
        case fecha = "fecha"
        case nombre = "nombre"
        case formaPago = "forma_pago"
        case url = "url"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.idTransaccion = try container.decode(String.self, forKey: .idTransaccion)
        self.idPasarela = try container.decode(String.self, forKey: .idPasarela)
        self.importe = try container.decode(String.self, forKey: .importe)
        self.moneda = try container.decode(String.self, forKey: .moneda)
        self.fecha = try container.decode(String.self, forKey: .fecha)
        self.nombre = try container.decode(String.self, forKey: .nombre)
        self.formaPago = try container.decode(String.self, forKey: .formaPago)
        self.url = try container.decode(String.self, forKey: .url)
    }

    public init(idTransaccion: String, idPasarela: String, importe: String, moneda: String, fecha: String, nombre: String, formaPago: String, url: String) {
        self.idTransaccion = idTransaccion
        self.idPasarela = idPasarela
        self.importe = importe
        self.moneda = moneda
        self.fecha = fecha
        self.nombre = nombre
        self.formaPago = formaPago
        self.url = url
    }
}


