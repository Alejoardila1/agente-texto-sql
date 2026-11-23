pipeline {
    agent any

    options {
        timeout(time: 15, unit: 'MINUTES')
    }

    environment {
        POSTGRES_DB       = 'ventas_db'
        POSTGRES_USER     = 'agente'
        POSTGRES_PASSWORD = credentials('postgres-password')
    }

    stages {
        stage('Verificar herramientas') {
            steps {
                bat 'docker --version'
                bat 'docker compose version'
            }
        }

        stage('Validar configuración') {
            steps {
                bat 'docker compose config -q'
            }
        }

        stage('Construir imágenes') {
            steps {
                bat 'docker compose build'
            }
        }

        stage('Levantar contenedores') {
            steps {
                bat 'docker compose up -d'
                bat 'docker compose ps'
            }
        }

        stage('Probar comunicación API - base de datos') {
            steps {
                powershell '''
                $ok = $false
                for ($i = 1; $i -le 20; $i++) {
                    try {
                        $r = Invoke-RestMethod -Uri "http://localhost:8000/db-check" -TimeoutSec 5
                        Write-Output ($r | ConvertTo-Json -Compress)
                        $ok = $true
                        break
                    } catch {
                        Write-Output "Esperando a la API ($i/20)..."
                        Start-Sleep -Seconds 3
                    }
                }
                if (-not $ok) { exit 1 }
                '''
            }
        }
    }

    post {
        always {
            bat 'docker compose down -v || exit 0'
        }
        success {
            echo 'Pipeline exitoso: los dos contenedores se comunican.'
        }
        failure {
            echo 'El pipeline falló. Revisar el log de la etapa en rojo.'
        }
    }
}