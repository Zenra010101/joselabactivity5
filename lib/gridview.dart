import 'package:flutter/material.dart';
import 'package:activity_5/itemlist.dart';
import 'package:activity_5/items.dart';

class Gridviewsetup extends StatefulWidget {
  const Gridviewsetup({super.key});

  @override
  State<Gridviewsetup> createState() => _GridviewsetupState();
}

class _GridviewsetupState extends State<Gridviewsetup> {
  Itemlist items = Itemlist();

  // Controllers for new entry dialog
  final TextEditingController imageController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController soldController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  bool liked = false;

  Widget listCard(Items item) => Card(
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            item.image,
            width: MediaQuery.of(context).size.width,
            height: 190,
            fit: BoxFit.cover,
          ),
          Text(
            item.title,
            softWrap: false,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 15),
          ),
          Text(
            '¥${item.price}',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          ratingSold(item),
          location(item),
          buttons(item),
        ],
      ),
    ),
  );

  Widget starsYellow(i) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (int x = 0; x < i; x++)
        const Icon(Icons.star, color: Colors.yellow, size: 20),
      for (int y = 0; y < 5 - i; y++)
        const Icon(Icons.star, color: Colors.grey),
    ],
  );

  //Rating Sold
  Widget ratingSold(Items item) => Row(
    children: [
      starsYellow(item.rate),
      const SizedBox(width: 5),
      Text('${item.sold} sold'),
    ],
  );

  //Location Widget
  Widget location(Items item) => Row(
    children: [
      const Icon(Icons.add_location, size: 18),
      Expanded(
        child: Text(
          item.location,
          softWrap: false,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ],
  );

  //Widget for buttonlike
  Widget buttonLike(Items item) => TextButton.icon(
    onPressed: () {},
    icon: const Icon(Icons.thumb_up_sharp, color: Colors.grey),
    label: const Text('Like', style: TextStyle(color: Colors.black26)),
  );

  //Widget for button add to cart
  Widget buttonaddtoCart(Items item) => TextButton.icon(
    onPressed: () {},
    icon: const Icon(Icons.remove_red_eye, color: Colors.grey),
    label: const Text('View', style: TextStyle(color: Colors.black26)),
  );

  //Widget parent button
  Widget buttons(Items item) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [buttonLike(item), buttonaddtoCart(item)],
  );

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Item"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: imageController,
                decoration: const InputDecoration(labelText: "Image Path"),
              ),
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: "Title"),
              ),
              TextField(
                controller: rateController,
                decoration: const InputDecoration(labelText: "Rate (1-5)"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: soldController,
                decoration: const InputDecoration(labelText: "Sold"),
              ),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(labelText: "Location"),
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: "Price"),
              ),
              Row(
                children: [
                  Checkbox(
                    value: liked,
                    onChanged: (val) {
                      setState(() {
                        liked = val ?? false;
                      });
                    },
                  ),
                  const Text("Liked"),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // cancel
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                items.itemList.add(
                  Items(
                    image: imageController.text,
                    title: titleController.text,
                    rate: int.tryParse(rateController.text) ?? 0,
                    sold: soldController.text,
                    location: locationController.text,
                    price: priceController.text,
                    liked: liked,
                  ),
                );
              });

              // clear controllers
              imageController.clear();
              titleController.clear();
              rateController.clear();
              soldController.clear();
              locationController.clear();
              priceController.clear();
              liked = false;

              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid View'),
        centerTitle: true,
        backgroundColor: Colors.grey,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showAddItemDialog,
          ),
        ],
      ),
      body: GridView.builder(
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 360,
        ),
        itemCount: items.itemList.length,
        itemBuilder: (BuildContext ctx, index) {
          return listCard(items.itemList[index]);
        },
      ),
    );
  }
}
