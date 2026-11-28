//
//  perfil.swift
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

public struct Perfil: Codable, Sendable {
    public let usuario: Usuario
    public let beneficiarios: [Beneficiarios]
    public let servicios: Servicios
    public let municipios: [Municipios]

    enum CodingKeys: String, CodingKey {
        case usuario = "usuario"
        case beneficiarios = "beneficiarios"
        case servicios = "servicios"
        case municipios = "municipios"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.usuario = try container.decode(Usuario.self, forKey: .usuario)
        self.beneficiarios = try container.decode([Beneficiarios].self, forKey: .beneficiarios)
        self.servicios = try container.decode(Servicios.self, forKey: .servicios)
        self.municipios = try container.decode([Municipios].self, forKey: .municipios)
    }

    public init(usuario: Usuario, beneficiarios: [Beneficiarios], servicios: Servicios, municipios: [Municipios]) {
        self.usuario = usuario
        self.beneficiarios = beneficiarios
        self.servicios = servicios
        self.municipios = municipios
    }
}

public struct Usuario: Codable, Sendable {
    public let id: Int
    public let tipoUsuario: Bool
    public let nombre: String
    public let primerApellido: String
    public let segundoApellido: String
    public let carnet: String
    public let tipoci: Int
    public let provincia: Int
    public let municipio: Int
    public let sexo: Int
    public let direccion: String
    public let movil: String
    public let email: String
    public let postPago: Bool

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case tipoUsuario = "tipo_usuario"
        case nombre = "nombre"
        case primerApellido = "primer_apellido"
        case segundoApellido = "segundo_apellido"
        case carnet = "carnet"
        case tipoci = "tipoci"
        case provincia = "provincia"
        case municipio = "municipio"
        case sexo = "sexo"
        case direccion = "direccion"
        case movil = "movil"
        case email = "email"
        case postPago = "post_pago"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.tipoUsuario = try container.decode(Bool.self, forKey: .tipoUsuario)
        self.nombre = try container.decode(String.self, forKey: .nombre)
        self.primerApellido = try container.decode(String.self, forKey: .primerApellido)
        self.segundoApellido = try container.decode(String.self, forKey: .segundoApellido)
        self.carnet = try container.decode(String.self, forKey: .carnet)
        self.tipoci = try container.decode(Int.self, forKey: .tipoci)
        self.provincia = try container.decode(Int.self, forKey: .provincia)
        self.municipio = try container.decode(Int.self, forKey: .municipio)
        self.sexo = try container.decode(Int.self, forKey: .sexo)
        self.direccion = try container.decode(String.self, forKey: .direccion)
        self.movil = try container.decode(String.self, forKey: .movil)
        self.email = try container.decode(String.self, forKey: .email)
        self.postPago = try container.decode(Bool.self, forKey: .postPago)
    }

    public init(id: Int, tipoUsuario: Bool, nombre: String, primerApellido: String, segundoApellido: String, carnet: String, tipoci: Int, provincia: Int, municipio: Int, sexo: Int, direccion: String, movil: String, email: String, postPago: Bool) {
        self.id = id
        self.tipoUsuario = tipoUsuario
        self.nombre = nombre
        self.primerApellido = primerApellido
        self.segundoApellido = segundoApellido
        self.carnet = carnet
        self.tipoci = tipoci
        self.provincia = provincia
        self.municipio = municipio
        self.sexo = sexo
        self.direccion = direccion
        self.movil = movil
        self.email = email
        self.postPago = postPago
    }
}

public struct Beneficiarios: Codable, Sendable { }

public struct Servicios: Codable, Sendable {
    public let moviles: [Servicio]
    public let fijos: [Servicio]
    public let nauta: [Servicio]
    public let nautaHogar: [Servicio]
    public let nautaCorreo: [Servicio]

    enum CodingKeys: String, CodingKey {
        case moviles = "moviles"
        case fijos = "fijos"
        case nauta = "nauta"
        case nautaHogar = "nauta_hogar"
        case nautaCorreo = "nauta_correo"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.moviles = try container.decode([Servicio].self, forKey: .moviles)
        self.fijos = try container.decode([Servicio].self, forKey: .fijos)
        self.nauta = try container.decode([Servicio].self, forKey: .nauta)
        self.nautaHogar = try container.decode([Servicio].self, forKey: .nautaHogar)
        self.nautaCorreo = try container.decode([Servicio].self, forKey: .nautaCorreo)
    }

    public init(moviles: [Servicio], fijos: [Servicio], nauta: [Servicio], nautaHogar: [Servicio], nautaCorreo: [Servicio]) {
        self.moviles = moviles
        self.fijos = fijos
        self.nauta = nauta
        self.nautaHogar = nautaHogar
        self.nautaCorreo = nautaCorreo
    }
}

public struct Servicio: Codable, Sendable {
    public let key: Int
    public let value: String

    enum CodingKeys: String, CodingKey {
        case key = "key"
        case value = "value"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.key = try container.decode(Int.self, forKey: .key)
        self.value = try container.decode(String.self, forKey: .value)
    }

    public init(key: Int, value: String) {
        self.key = key
        self.value = value
    }
}

public struct Municipios: Codable, Sendable {
    public let id: Int
    public let name: String
    public let provinciaId: Int
    public let municipalitieDpa: String
    public let storeCodeName: String

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case name = "name"
        case provinciaId = "provincia_id"
        case municipalitieDpa = "municipalitie_dpa"
        case storeCodeName = "store_code_name"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int.self, forKey: .id)
        self.name = try container.decode(String.self, forKey: .name)
        self.provinciaId = try container.decode(Int.self, forKey: .provinciaId)
        self.municipalitieDpa = try container.decode(String.self, forKey: .municipalitieDpa)
        self.storeCodeName = try container.decode(String.self, forKey: .storeCodeName)
    }

    public init(id: Int, name: String, provinciaId: Int, municipalitieDpa: String, storeCodeName: String) {
        self.id = id
        self.name = name
        self.provinciaId = provinciaId
        self.municipalitieDpa = municipalitieDpa
        self.storeCodeName = storeCodeName
    }
}

