class CityModel {
  final int? id;
  final String? nome;
  final Microrregiao? microrregiao;
  final RegiaoImediata? regiaoImediata;

  const CityModel({
    this.id,
    this.nome,
    this.microrregiao,
    this.regiaoImediata,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'] as int?,
      nome: json['nome'] as String?,
      microrregiao: json['microrregiao'] == null
          ? null
          : Microrregiao.fromJson(json['microrregiao'] as Map<String, dynamic>),
      regiaoImediata: json['regiao-imediata'] == null
          ? null
          : RegiaoImediata.fromJson(
              json['regiao-imediata'] as Map<String, dynamic>,
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      if (microrregiao != null) 'microrregiao': microrregiao!.toJson(),
      if (regiaoImediata != null) 'regiao-imediata': regiaoImediata!.toJson(),
    };
  }
}

class Microrregiao {
  final int? id;
  final String? nome;
  final Mesorregiao? mesorregiao;

  const Microrregiao({this.id, this.nome, this.mesorregiao});

  factory Microrregiao.fromJson(Map<String, dynamic> json) {
    return Microrregiao(
      id: json['id'] as int?,
      nome: json['nome'] as String?,
      mesorregiao: json['mesorregiao'] == null
          ? null
          : Mesorregiao.fromJson(json['mesorregiao'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      if (mesorregiao != null) 'mesorregiao': mesorregiao!.toJson(),
    };
  }
}

class Mesorregiao {
  final int? id;
  final String? nome;
  final UF? uf;

  const Mesorregiao({this.id, this.nome, this.uf});

  factory Mesorregiao.fromJson(Map<String, dynamic> json) {
    return Mesorregiao(
      id: json['id'] as int?,
      nome: json['nome'] as String?,
      uf: json['UF'] == null ? null : UF.fromJson(json['UF'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      if (uf != null) 'UF': uf!.toJson(),
    };
  }
}

class UF {
  final int? id;
  final String? sigla;
  final String? nome;
  final Regiao? regiao;

  const UF({this.id, this.sigla, this.nome, this.regiao});

  factory UF.fromJson(Map<String, dynamic> json) {
    return UF(
      id: json['id'] as int?,
      sigla: json['sigla'] as String?,
      nome: json['nome'] as String?,
      regiao: json['regiao'] == null
          ? null
          : Regiao.fromJson(json['regiao'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sigla': sigla,
      'nome': nome,
      if (regiao != null) 'regiao': regiao!.toJson(),
    };
  }
}

class Regiao {
  final int? id;
  final String? sigla;
  final String? nome;

  const Regiao({this.id, this.sigla, this.nome});

  factory Regiao.fromJson(Map<String, dynamic> json) {
    return Regiao(
      id: json['id'] as int?,
      sigla: json['sigla'] as String?,
      nome: json['nome'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'sigla': sigla,
      'nome': nome,
    };
  }
}

class RegiaoImediata {
  final int? id;
  final String? nome;
  final Mesorregiao? regiaoIntermediaria;

  const RegiaoImediata({this.id, this.nome, this.regiaoIntermediaria});

  factory RegiaoImediata.fromJson(Map<String, dynamic> json) {
    return RegiaoImediata(
      id: json['id'] as int?,
      nome: json['nome'] as String?,
      regiaoIntermediaria: json['regiao-intermediaria'] == null
          ? null
          : Mesorregiao.fromJson(
              json['regiao-intermediaria'] as Map<String, dynamic>,
            ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      if (regiaoIntermediaria != null)
        'regiao-intermediaria': regiaoIntermediaria!.toJson(),
    };
  }
}
