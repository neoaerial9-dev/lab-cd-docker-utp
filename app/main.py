from fastapi import FastAPI

app = FastAPI(
    title='API de Despliegue Continuo UTP',
    version='1.0.0'
)

@app.get('/health')
def health_check():
    '''Endpoint utilizado por orquestadores y monitores de salud'''
    return {
        'status': 'healthy',
        'service': 'lab-cd-utp',
        'environment': 'production'
    }

@app.get('/saludo/{nombre}')
def saludar(nombre: str):
    return {'mensaje': f'Hola {nombre}, bienvenido al laboratorio de CD UTP'}