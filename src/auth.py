def login(usuario: str, senha: str) -> bool:
    """Autenticação de exemplo."""
    return bool(usuario.strip()) and len(senha) >= 6
