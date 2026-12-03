const express = require('express');
const cors = require('cors');
const { createClient } = require('@supabase/supabase-js');

const app = express();
app.use(cors());
app.use(express.json());

// Inicializar o Supabase com as variáveis de ambiente da Vercel
const supabaseUrl = process.env.SUPABASE_URL;
const supabaseKey = process.env.SUPABASE_KEY;
const supabase = createClient(supabaseUrl, supabaseKey);

// Rota de teste inicial
app.get('/', (req, res) => {
    res.send('Servidor Multicaixa ativo na Vercel com Supabase!');
});

// Rota GET para listar todos os IBANs da base de dados
app.get('/api/ibans', async (req, res) => {
    try {
        const { data, error } = await supabase.from('ibans').select('*');
        if (error) throw error;
        res.json(data);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// Rota POST para adicionar um novo IBAN à base de dados
app.post('/api/ibans', async (req, res) => {
    const { iban, titular } = req.body;
    try {
        const { data, error } = await supabase
            .from('ibans')
            .insert([{ iban, titular }]);

        if (error) throw error;
        res.status(201).json({ message: 'IBAN adicionado com sucesso!', data });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

module.exports = app;
