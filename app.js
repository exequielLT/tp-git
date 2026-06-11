// Configuración de Seguridad para la Integración Cloud
// Estas variables se alimentan desde las Application Settings en Azure
const CONFIG = {
    supabaseUrl: "URL_SUPABASE_PLACEHOLDER", // Configurar en Azure
    supabaseKey: "KEY_SUPABASE_PLACEHOLDER"  // Configurar en Azure
};

document.getElementById('appointmentForm').addEventListener('submit', function(e) {
    e.preventDefault();
    const paciente = document.getElementById('paciente').value;
    
    // Simulación de envío seguro a la API de Supabase
    console.log(`Conectando con: ${CONFIG.supabaseUrl}`);
    alert(`Turno registrado para ${paciente}. Los datos se han enviado de forma segura.`);
});