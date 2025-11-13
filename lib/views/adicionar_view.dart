// lib/views/adicionar_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/adicionar_controller.dart';
import '../models/adicionar_model.dart';

class AdicionarView extends StatefulWidget {
  @override
  _AdicionarViewState createState() => _AdicionarViewState();
}

class _AdicionarViewState extends State<AdicionarView> {
  int _selectedIndex = 1;
  final Color primaryColor = Color(0xFF18A558);

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    String? routeName;
    if (index == 0) {
      routeName = '/feed'; // Início
    } else if (index == 2) {
      routeName = '/localizacao'; // Mapa
    } else if (index == 3) { // Ranking
      routeName = '/ranking';
    } else if (index == 4) {
      routeName = '/perfil'; // Perfil
    }

    if (routeName != null) {
      Navigator.of(context).pushReplacementNamed(routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<AdicionarController>(context);
    final model = controller.model;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pushReplacementNamed('/feed'),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Adicionar Reciclagem', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Registre seu vidro reciclado e ganhe pontos', style: TextStyle(color: Colors.white70, fontSize: 14)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (model.mensagemSucesso != null)
              _buildStatusMessage(model.mensagemSucesso!, Colors.green),
            if (model.mensagemErro != null)
              _buildStatusMessage(model.mensagemErro!, Colors.red),

            Text('Tipo de Vidro *', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
            SizedBox(height: 10),
            _buildTipoVidroSelection(controller, model),
            SizedBox(height: 25),

            _buildTextField(
                'Peso (kg) *',
                'Ex: 2.5',
                Icons.balance,
                model.pesoController,
                TextInputType.numberWithOptions(decimal: true)
            ),
            _buildTextField(
                'Local',
                'Ex: Ponto de coleta do bairro',
                Icons.location_on_outlined,
                model.localController
            ),

            Text('Foto', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
            SizedBox(height: 10),
            _buildPhotoPicker(controller, model),
            SizedBox(height: 20),

            Text('Observações', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
            SizedBox(height: 10),
            _buildObservationsField(model.observacoesController),
            SizedBox(height: 30),

            ElevatedButton(
              onPressed: model.isLoading ? null : () => controller.registrarReciclagem(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                elevation: 5,
              ),
              child: model.isLoading
                  ? CircularProgressIndicator(color: Colors.white)
                  : Text('Registrar Reciclagem', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
      // --- Barra de Navegação Inferior ---
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline), label: 'Adicionar'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Mapa'),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Ranking'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey.shade600,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildStatusMessage(String message, Color color) {
    return Container(
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Icon(color == Colors.green ? Icons.check_circle_outline : Icons.error_outline, color: color),
          SizedBox(width: 10),
          Expanded(child: Text(message, style: TextStyle(color: color, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }

  Widget _buildTipoVidroSelection(AdicionarController controller, AdicionarModel model) {
    final List<Map<String, dynamic>> tipos = [
      {'label': 'Transparente', 'color': Colors.blue},
      {'label': 'Verde', 'color': Colors.green},
      {'label': 'Marrom', 'color': Colors.orange},
      {'label': 'Misto', 'color': Colors.purple},
    ];

    return Wrap(
      spacing: 15.0,
      runSpacing: 15.0,
      children: tipos.map((tipo) {
        bool isSelected = model.tipoVidroSelecionado == tipo['label'];
        return GestureDetector(
          onTap: () => controller.setTipoVidro(tipo['label']),
          child: Container(
            width: (MediaQuery.of(context).size.width - 62) / 2,
            height: 80,
            decoration: BoxDecoration(
              color: isSelected ? tipo['color'].withOpacity(0.1) : Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isSelected ? tipo['color'] : Colors.grey.shade300,
                width: isSelected ? 2.5 : 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: isSelected ? tipo['color'].withOpacity(0.2) : Colors.black12,
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Text(
                tipo['label'],
                style: TextStyle(
                  color: isSelected ? tipo['color'] : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTextField(String label, String hint, IconData icon, TextEditingController controller, [TextInputType? keyboardType]) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
          SizedBox(height: 10),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon, color: primaryColor),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.grey.shade200,
              contentPadding: EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildObservationsField(TextEditingController controller) {
    return TextField(
      controller: controller,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Adicione observações...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey.shade200,
        contentPadding: EdgeInsets.all(15.0),
      ),
    );
  }

  // Widget: Picker de Fotos - CORRIGIDO
  Widget _buildPhotoPicker(AdicionarController controller, AdicionarModel model) {
    return GestureDetector(
      onTap: controller.adicionarFoto,
      child: Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: model.fotoCaminho != null ? primaryColor : Colors.grey.shade400,
            style: BorderStyle.solid, // CORRIGIDO: O 'dashed' não existe nativamente.
            width: 2,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(model.fotoCaminho != null ? Icons.check_circle : Icons.camera_alt_outlined, color: model.fotoCaminho != null ? primaryColor : Colors.grey.shade600, size: 30),
              SizedBox(height: 5),
              Text(
                model.fotoCaminho != null ? 'Foto Adicionada!' : 'Adicionar foto',
                style: TextStyle(color: model.fotoCaminho != null ? primaryColor : Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}