const express = require('express');
const cors = require('cors');
const { createClient } = require('@supabase/supabase-js');

const app = express();
app.use(cors());
app.use(express.json());

const supabaseUrl = process.env.SUPABASE_URL;
const supabaseKey = process.env.SUPABASE_KEY;

if (!supabaseUrl || !supabaseKey) {
    console.error('ERRO: SUPABASE_URL ou SUPABASE_KEY não configuradas.');
}

const supabase = createClient(supabaseUrl || '', supabaseKey || '');

app.get('/', (req, res) => {
    res.send('Servidor Multicaixa ativo na Vercel com Supabase!');
});

app.get('/api/ibans', async (req, res) => {
    try {
        if (!supabaseUrl || !supabaseKey) {
            return res.status(500).json({ error: 'Variáveis do Supabase em falta na Vercel.' });
        }

        const { data, error } = await supabase.from('ibans').select('*');
        if (error) throw error;
        res.json(data);
    } catch (err) {
        console.error('Erro em GET /api/ibans:', err);
        res.status(500).json({ error: err.message });
    }
});

app.post('/api/ibans', async (req, res) => {
    const { iban, titular } = req.body;
    try {
        if (!supabaseUrl || !supabaseKey) {
            return res.status(500).json({ error: 'Variáveis do Supabase em falta na Vercel.' });
        }

        const { data, error } = await supabase
            .from('ibans')
            .insert([{ iban, titular }])
            .select();

        if (error) throw error;
        res.status(201).json({ message: 'IBAN adicionado com sucesso!', data });
    } catch (err) {
        console.error('Erro em POST /api/ibans:', err);
        res.status(500).json({ error: err.message });
    }
});

module.exports = app;