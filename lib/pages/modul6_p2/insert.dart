import 'package:flutter/material.dart';
import 'data.dart';

class Insert extends StatefulWidget {
  final int? index;
  final dynamic value;
  const Insert({super.key, this.index, this.value});

  @override
  State<Insert> createState() => _InsertState();
}

class _InsertState extends State<Insert> {
  // controller TextField untuk validasi
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getData();
  }

  // cek semua data sudah diisi atau belum
  bool isDataValid() {
    if(nameController.text.isEmpty){
      return false;
    }
    if(addressController.text.isEmpty){
      return false;
    }
    if(phoneController.text.isEmpty){
      return false;
    }
    return true;
  }

  void getData(){
    // artinya ini adalah operasi update
    if(widget.index != null && widget.value != null){
      setState(() {
        nameController.text = widget.value['name'];
        addressController.text = widget.value['address'];
        phoneController.text = widget.value['phone'];
      });
    }
  }

  // proses menyimpan data yang diinput user ke Shared Preferences
  void saveData() async {
    if(isDataValid()){
      var customer = {
        'name': nameController.text,
        'address': addressController.text,
        'phone': phoneController.text
      };

      // ambil data Shared Preferences sebagai list
      var savedData = await Data.getData();

      if(widget.index == null){
        // proses insert
        savedData.insert(0, customer);
      } else {
        // proses update
        savedData[widget.index] = customer;
      }
      
      await Data.saveData(savedData);
      if (mounted) Navigator.pop(context);
    } else {
      showDialog(
        context: context,
        builder: (context){
          return AlertDialog(
            title: const Text('Empty Field'),
            content: const Text('Please fill all field.'),
            actions: <Widget>[
              TextButton(
                onPressed: (){
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              )
            ],
          );
        }
      );
    }
  }

  void deleteData() async {
    var savedData = await Data.getData();
    savedData.removeAt(widget.index);
    await Data.saveData(savedData);
    if (mounted) Navigator.pop(context);
  }

  Widget getDeleteButton(){
    if(widget.index != null && widget.value != null){
      return TextButton(
        onPressed: (){
          deleteData();
        },
        child: const Text(
          'DELETE',
          style: TextStyle(color: Colors.white),
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Insert'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: <Widget>[
          getDeleteButton(),
          TextButton(
            onPressed: (){
              saveData();
            },
            child: const Text(
              'SAVE',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('Name'),
            TextField(
              controller: nameController,
            ),
            const Padding(padding: EdgeInsets.only(top: 20)),
            const Text('Address'),
            TextField(
              controller: addressController,
            ),
            const Padding(padding: EdgeInsets.only(top: 20)),
            const Text('Phone'),
            TextField(
              controller: phoneController,
            )
          ],
        ),
      )
    );
  }
}
